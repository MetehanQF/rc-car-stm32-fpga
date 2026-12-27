"""The car without the car: behaves at the other end of real serial ports, in real time, so that drive.py runs
exactly as it will on the Raspberry Pi. virtual.py starts both."""
import json
import os
import socket
import threading
import time
import tty
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import numpy as np

from rover.geometry import compose, inverse
from rover.home import Home
from rover.params import HALF_L
from rover.store import Keeper

from .eye import picture
from .life import move_in
from .simulation import DT, Body
from .stm32 import GYRO
from .survey import survey
from .track import lane, line
from .world import box, random_house, random_room

PAGE = Path(__file__).with_name('remote.html')
PICTURES = 0.1
MANUAL = 1                              # state of the STM32
ROOMS = ('Salon', 'Mutfak', 'Yatak odası', 'Çalışma odası', 'Çocuk odası', 'Banyo')


class Wire:
    """One end of a pseudo-terminal; `path` is what the other program opens as its serial port."""
    def __init__(self, link):
        self.fd, self.far = os.openpty()
        tty.setraw(self.far)
        os.set_blocking(self.fd, False)
        self.path = os.ttyname(self.far)
        if os.path.islink(link):
            os.unlink(link)
        os.symlink(self.path, link)
        self.waiting = b''

    def pump(self, device):
        try:
            heard = os.read(self.fd, 65536)
        except OSError:
            heard = b''
        if heard:
            device.write(heard)
        self.waiting = (self.waiting + device.read())[-60000:]
        try:
            self.waiting = self.waiting[os.write(self.fd, self.waiting):] if self.waiting else b''
        except BlockingIOError:                 # nobody reads: a real cable loses it too
            pass


class VirtualCar:
    def __init__(self, folder, seed, attendant=False, house=False, people=0, track=None):
        self.people, self.track = people, track
        self.attendant, self.idle_since = attendant, None
        self.lock = threading.Lock()
        self.folder = Path(folder)
        self.stm32, self.lidar = Wire(self.folder / 'stm32'), Wire(self.folder / 'lidar')
        self.slow = 0.0
        self.new_room(seed, house)
        self.pictures = socket.socket(socket.AF_UNIX)
        self.pictures.bind(str(self.folder / 'camera'))
        self.pictures.listen()
        threading.Thread(target=self._show, daemon=True).start()
        threading.Thread(target=self._live, daemon=True).start()

    def new_room(self, seed, house=False):
        if self.track:
            world, start, course, *_ = lane(seed) if self.track == 'lane' else line(seed, self.track)
            goal = course[len(course) // 2]
        else:
            world, start, goal = random_house(seed) if house else random_room(seed)
        self.places = goal if house else [goal]
        if self.people:
            move_in(world, start, np.random.default_rng(), self.people)
        with self.lock:
            self.seed, self.body = seed, Body(world, start, seed, stm32=True)
            self.switch_on_at = 1.5             # sticks let go for a moment, then somebody flicks the autonomy switch

    def _live(self):
        due = time.monotonic()
        while True:
            with self.lock:
                body = self.body
                body.move()
                self.stm32.pump(body.board)
                self.lidar.pump(body.laser)
                if self.switch_on_at is not None and body.t > self.switch_on_at:
                    self.switch_on_at = None
                    if body.board.controller:
                        body.board.controller['auto'] = True
                if self.attendant:
                    self._attend(body)
                body.drive()
            due += DT
            late = time.monotonic() - due
            self.slow = max(self.slow * 0.999, late)
            if late > 0.2:                      # this computer is too busy: time in the room passes more slowly
                due += late
            time.sleep(max(0, -late))

    def _attend(self, body):
        """The switch is on, but the STM32 has taken the car away from the Pi, whose program was restarted or held up."""
        k = body.board.controller
        if not (k and k['auto'] and body.board.state == MANUAL):
            self.idle_since = None
        elif self.idle_since is None:
            self.idle_since = body.t
        elif body.t - self.idle_since > 2:
            k['auto'], self.switch_on_at = False, body.t + 1

    def _show(self):
        """Pictures one after the other to whoever connects, as rpicam-vid writes them."""
        while True:
            client = self.pictures.accept()[0]
            threading.Thread(target=self._film, args=(client,), daemon=True).start()

    def _film(self, client):
        with client:
            try:
                while True:
                    with self.lock:
                        world, pose = self.body.world, self.body.vehicle.pose.copy()
                    client.sendall(picture(world, pose))
                    time.sleep(PICTURES)
            except OSError:
                pass

    # ---------------------------------------------------- somebody in the room with the car (sim/remote.html)
    def command(self, c):
        what = c['do']
        if what == 'room':
            return self.new_room(int(c['seed']) % 1_000_000)
        with self.lock:
            board = self.body.board
            if what == 'controller':
                keep = dict(throttle=0, steering=0, speed=2, auto=False, stop=False)
                board.controller = (board.controller or keep) if c['on'] else None
            elif what == 'set' and board.controller and c['name'] in board.controller:
                board.controller[c['name']] = int(c['value']) if c['name'] in ('throttle', 'steering', 'speed') else bool(c['value'])
            elif what == 'emergency':
                board.emergency = bool(c['on'])
            elif what == 'break':
                name, on = c['name'], bool(c['on'])
                if name == 'lidar':
                    self.body.laser.fault = on
                    self.body.laser.scanning = False
                elif name == 'cable':
                    board.pi_to_board = board.board_to_pi = not on
                else:
                    board.broken ^= {GYRO if name == 'gyro' else int(name)} if (on != ((GYRO if name == 'gyro' else int(name)) in board.broken)) else set()
            elif what == 'battery':
                board.battery = float(c['value'])
            elif what == 'box':
                x, y, th = self.body.vehicle.pose
                far = HALF_L + 0.1 + float(c.get('gap', 0.5))
                self.body.world.add(box(x + far * np.cos(th), y + far * np.sin(th), 0.2, 0.3, th), low=bool(c['low']))
            else:
                raise ValueError('unknown command')

    def snapshot(self):
        with self.lock:
            b, board = self.body, self.body.board
            return dict(seed=self.seed, t=round(b.t, 1), pose=[round(float(v), 3) for v in b.vehicle.pose],
                        start=[round(float(v), 3) for v in b.start], collisions=b.vehicle.collisions,
                        controller=board.controller, emergency=board.emergency, state=board.state, battery=board.battery,
                        broken=sorted(board.broken), lidar_fault=b.laser.fault, cable=not board.pi_to_board, late=round(self.slow, 3),
                        room=[b.world.width, b.world.height],
                        shapes=[dict(low=bool(low), points=np.round(p, 2).tolist()) for p, low in b.world.shapes])


def furnish(world, start, places, folder):
    """The map of the flat and the names of its rooms, as if the car had been shown round. Not when it already has a map,
    or the owner has put one aside."""
    folder = Path(folder)
    if any(folder.glob('map.npz*')):
        return
    keeper, home = Keeper(folder / 'map.npz'), Home(folder / 'home.json')
    keeper.tend(survey(world, start, np.random.default_rng(1)), 0.0, now=True)
    for name, spot in zip((*ROOMS[:len(places) - 1], 'Koridor'), places):
        x, y, _ = compose(inverse(start), (*spot, 0.0))
        home.add_place(name, x, y)


def serve(car, port):
    class Handler(BaseHTTPRequestHandler):
        def log_message(self, *arguments):
            pass

        def reply(self, code, body, kind='application/json'):
            self.send_response(code)
            self.send_header('Content-Type', kind + '; charset=utf-8')
            self.send_header('Content-Length', str(len(body)))
            self.send_header('Cache-Control', 'no-store')
            self.end_headers()
            self.wfile.write(body)

        def do_GET(self):
            if self.path == '/':
                self.reply(200, PAGE.read_bytes(), 'text/html')
            elif self.path == '/state':
                self.reply(200, json.dumps(car.snapshot()).encode())
            else:
                self.reply(404, b'{}')

        def do_POST(self):
            size = int(self.headers.get('Content-Length') or 0)
            if size > 1000 or self.headers.get('Content-Type') != 'application/json':
                return self.reply(400, b'{}')
            try:
                car.command(json.loads(self.rfile.read(size)))
                self.reply(200, b'{}')
            except (ValueError, KeyError, TypeError) as e:
                self.reply(400, json.dumps({'error': str(e)}).encode())
    server = ThreadingHTTPServer(('127.0.0.1', port), Handler)
    server.daemon_threads = True
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return server
