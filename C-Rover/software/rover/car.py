"""The program on the car: opens the STM32's and the LiDAR's serial ports, runs the autonomy between them, and knows
at any time why the car is not driving. Whatever is unplugged is opened again until it is back.

step() is called about 50 times a second; everything else may be called from other threads."""
import threading
import time
from collections import deque

from .autonomy import Autonomy
from .battery import Battery
from .home import Home
from .lidar import Rplidar
from .stm32 import AUTONOMOUS, Stm32

REOPEN = 1.0                # seconds between attempts to open a port
SILENT = 0.5                # the STM32 reports every 0.1 s
LOOKS_ROUND = 1.5           # seconds it stands at a stop of a tour before it goes on
PHOTO_TAKES = 15.0          # longest wait for a photo there
STOPS = 20
GOAL_WAITS = 300.0          # a goal nobody lets the car drive to is dropped: it must not set off for it hours later
STM32_SAYS = {0: 'release_sticks', 1: 'switch', 2: 'switch', 4: 'phone', 5: 'stopped', 6: 'no_link', 7: 'emergency'}


class Car:
    """The first two arguments open a port, or raise OSError; the others keep the map (store.py), what the owner told
    about the house (home.py) and photos (album.py)."""
    def __init__(self, open_stm32, open_lidar, keeper=None, home=None, album=None):
        self.lock = threading.RLock()
        self.keeper = keeper
        self.home, self.album = home or Home(), album
        saved = keeper.load() if keeper else None
        if saved is None and (self.home.places or self.home.zones):
            self.home.set_aside()               # its map is gone, and without that it means nothing
        self.autonomy = Autonomy(saved)
        self.tour = None                        # dict(stops, at, photos, over); see start_tour()
        self._leave_at = self._photo = None
        self.battery = Battery()
        self.stm32 = self.lidar = None
        self.events = deque(maxlen=200)         # (number, wall clock, what, detail)
        self.goal_dropped = False
        self._open = {'stm32': open_stm32, 'lidar': open_lidar}
        self._ports, self._retry = {}, {'stm32': -1e9, 'lidar': -1e9}
        self._heard = {'gyro': -1e9, 'ranges': -1e9}
        self._engaged_at = None
        self._told = {}
        self._count = 0
        self.t = 0.0
        self._zone()

    # ------------------------------------------------- what the serial lines bring (see interface.py)
    def on_gyro(self, t, yaw_rate):
        self._heard['gyro'] = t
        self.autonomy.on_gyro(t, yaw_rate)

    def on_tof(self, t, ranges):
        self._heard['ranges'] = t
        self.autonomy.on_tof(t, ranges)

    def on_motors(self, *report):
        self.autonomy.on_motors(*report)

    def on_scan(self, scan):
        self.autonomy.on_scan(scan)

    # ------------------------------------------------------------------------------------------ loop
    def step(self, t):
        with self.lock:
            self.t = t
            for name in self._open:
                self._keep_open(name, t)
            self._use('stm32', lambda: self.stm32.receive(t))
            self._use('lidar', lambda: self.lidar.receive(t))
            command = self.autonomy.control(t)
            self._use('stm32', lambda: self.stm32.send(command))
            self._watch_goal(t)
            self._tend_tour(t)
            self._note(t)
            self.save()

    def save(self, now=False):
        with self.lock:
            if self.keeper and self.autonomy.worth_saving():
                self.keeper.tend(self.autonomy.grid, self.t, now)

    def _keep_open(self, name, t):
        if name in self._ports or t - self._retry[name] < REOPEN:
            return
        self._retry[name] = t
        try:
            port = self._open[name]()
        except OSError:
            return
        self._ports[name] = port
        if name == 'stm32':
            self.stm32 = Stm32(port, self, t)
        else:
            self.lidar = Rplidar(port, self.on_scan)

    def _use(self, name, action):
        if name not in self._ports:
            return
        try:
            action()
        except OSError:                         # unplugged
            port = self._ports.pop(name)
            getattr(port, 'close', lambda: None)()
            if name == 'stm32':
                self.stm32 = None
                self.autonomy.on_motors(self.t, 0.0, 0.0, False, 0.3)
            else:
                self.lidar = None

    def _watch_goal(self, t):
        if self.autonomy.goal is None or self._engaged() or self._engaged_at is None:
            self._engaged_at = t
        elif t - self._engaged_at > GOAL_WAITS:
            self.autonomy.cancel()
            self.goal_dropped = True

    def _engaged(self):
        return self.stm32 is not None and self.stm32.state == AUTONOMOUS and self.t - self.stm32.heard < SILENT

    # ----------------------------------------------------------------------- for whoever looks at it
    def hindrance(self):
        """What has to happen before the autonomy can drive, the most important first; None when nothing."""
        link = self.stm32
        if link is None:
            return 'stm32_missing'
        if link.heard is None or self.t - link.heard > SILENT:
            return 'stm32_silent'
        if link.state in (5, 7):
            return STM32_SAYS[link.state]
        for name in ('lidar', 'gyro', 'ranges'):
            if not self.working(name):
                return name
        if self.autonomy.state == 'calibrating':
            return 'calibrating'
        return STM32_SAYS.get(link.state)

    def working(self, name):
        if name == 'lidar':
            return self.lidar is not None and self.lidar.state == 'turning'
        return self.t - self._heard[name] < SILENT

    def _note(self, t):
        """Writes down what changed."""
        now = {'autonomy': self.autonomy.state, 'hindrance': self.hindrance()}
        if self.autonomy.place:
            now['place'] = self.autonomy.place
        self.battery.read(t, self.stm32.battery if self.stm32 else None)
        now['battery'] = self.battery.told
        for what, value in now.items():
            if self._told.get(what, 'ok' if what == 'battery' else '') != value:
                self._told[what] = value
                self.tell(what, value)

    def tell(self, what, value):
        with self.lock:
            self._count += 1
            self.events.append((self._count, time.time(), what, value))

    # -------------------------------------------------------------------------------------- commands
    def set_goal(self, x, y):
        with self.lock:
            self._head_for(x, y)
            self.tour = None

    def _head_for(self, x, y):
        if self.autonomy.state in ('calibrating', 'lost'):
            raise ValueError(self.autonomy.state)
        if not self.autonomy.grid.near(x, y):
            raise ValueError('outside the map')
        if self.autonomy.grid.forbids(x, y):
            raise ValueError('forbidden')
        self.goal_dropped = False
        self._engaged_at = self.t
        self.autonomy.set_goal(x, y)

    def stop(self):
        with self.lock:
            self.goal_dropped = False
            self.tour = None
            self.autonomy.cancel()

    # ------------------------------------------------------------------- what it knows about the house
    def knows_house(self):
        """Is the car on the map that places and forbidden areas belong to?"""
        return self.autonomy.saved is None and self.autonomy.state not in ('calibrating', 'lost')

    def _at_home(self):
        if not self.knows_house():
            raise ValueError('lost')

    def _zone(self):
        self.autonomy.forbid([z['points'] for z in self.home.zones])

    def add_place(self, name, x=None, y=None):
        with self.lock:
            self._at_home()
            if x is None:                       # here
                x, y = self.autonomy.pose[:2]
            if not self.autonomy.grid.near(x, y):
                raise ValueError('outside the map')
            self.home.add_place(name, x, y)

    def set_base(self):
        with self.lock:
            self._at_home()
            self.home.set_base(*self.autonomy.pose[:2])

    def add_zone(self, points):
        with self.lock:
            self._at_home()
            self.home.add_zone(points)
            self._zone()

    def remove(self, number):
        with self.lock:
            self._at_home()
            self.home.remove(number)
            self._zone()

    def start_tour(self, numbers, photos=False, back=False):
        """To one place after the other; at each it stands for a moment and, if asked, takes a photo. What cannot be
        reached is left out."""
        with self.lock:
            self._at_home()
            if not isinstance(numbers, list) or len(numbers) > STOPS:
                raise ValueError('too many')
            stops = [dict(name=p['name'], x=p['x'], y=p['y'], state='waiting') for p in map(self.home.place, numbers)]
            if back:
                stops.append(dict(name=None, x=self.home.base[0], y=self.home.base[1], state='waiting'))      # no name: home
            if not stops:
                raise ValueError('no such place')
            self.tour = dict(stops=stops, at=-1, photos=bool(photos and self.album), over=False)
            self._next_stop()

    def _next_stop(self):
        tour, self._leave_at, self._photo = self.tour, None, None
        while tour['at'] + 1 < len(tour['stops']):
            tour['at'] += 1
            stop = tour['stops'][tour['at']]
            try:
                self._head_for(stop['x'], stop['y'])
                stop['state'] = 'going'
                return
            except ValueError:
                stop['state'] = 'missed'
        tour['over'] = True
        if len(tour['stops']) > 1 or tour['photos']:
            self.tell('tour', 'missed' if any(s['state'] == 'missed' for s in tour['stops']) else 'done')

    def _tend_tour(self, t):
        tour, state = self.tour, self.autonomy.state
        if tour is None or tour['over'] or state == 'driving':
            return
        stop = tour['stops'][tour['at']]
        if state in ('unreachable', 'stuck'):
            stop['state'] = 'missed'
            self._next_stop()
        elif state != 'arrived':                # the goal is gone: given up, or lost
            self.tour = None
        elif self._leave_at is None:
            stop['state'] = 'there'
            last = tour['at'] == len(tour['stops']) - 1
            self._leave_at = t + (0 if last else LOOKS_ROUND)
            if tour['photos'] and stop['name']:
                self._photo = taken = threading.Event()
                self._leave_at = t + PHOTO_TAKES
                self.photograph(stop['name'], taken.set)
        elif t >= self._leave_at or self._photo is not None and self._photo.is_set():
            self._next_stop()

    def photograph(self, label='', then=lambda: None):
        def told(good):
            self.tell('photo', 'taken' if good else 'failed')
            then()
        if self.album is None:
            raise ValueError('no camera')
        self.album.shoot(label, told)

    def forget_map(self):
        """Starts afresh: where the car stands now becomes the origin of an empty map. The saved one is put aside."""
        with self.lock:
            if self.keeper:
                self.keeper.forget()
            self.home.set_aside()
            limit, motors = self.autonomy.limit, self.autonomy._motors
            self.autonomy, self.tour = Autonomy(), None
            self.autonomy.limit, self.autonomy._motors = limit, motors
            self.goal_dropped = False
