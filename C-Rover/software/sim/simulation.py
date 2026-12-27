"""Runs the autonomy in a room and keeps score against the truth."""
import time

import numpy as np

from rover.autonomy import DONE, Autonomy
from rover.car import Car
from rover.geometry import compose, inverse, wrap

from .eye import picture
from .lidar import FakeRplidar
from .sensors import Sensors
from .stm32 import Board
from .vehicle import Vehicle

DT = 0.02
SCAN_LATENCY = 2              # steps between the end of a turn and the scan reaching the autonomy
PICTURE_EVERY, PICTURE_LATENCY = 7, 7       # steps; the autonomy reckons with a latency of 6
USB_LATENCY = 1               # the same for the LiDAR's bytes; its driver cannot know, and thinks them this much newer


class Body:
    """The car without its Raspberry Pi: wheels, sensors, and with `stm32` the STM32's program and both serial ports."""
    def __init__(self, world, start, seed=0, harsh=False, stm32=False):
        rng = np.random.default_rng([seed, 1])
        self.world, self.start = world, np.array(start, float)
        self.vehicle, self.sensors = Vehicle(start, rng), Sensors(rng)
        if harsh:                                  # far worse than expected, to see where it breaks
            self.vehicle.gain *= 0.8
            self.vehicle.scrub = rng.uniform(1.0, 2.6)
            self.vehicle.slip_size = 0.15
            self.sensors.lidar_noise, self.sensors.lidar_bias = 0.03, rng.choice([-0.03, 0.03])
            self.sensors.lidar_dropout, self.sensors.tof_noise = 0.15, 3.0
        self.t, self.n = 0.0, 0
        self.board = Board() if stm32 else None
        self.laser = FakeRplidar() if stm32 else None
        self.times, self.trail = [0.0], [self.start.copy()]
        self.waiting = []
        self.driven = 0.0

    def move(self):
        """The first half of a step: DT passes, and the sensors measure."""
        self.n += 1
        self.t = self.n * DT
        before = self.vehicle.pose
        self.world.move(self.t, DT, before)
        self.vehicle.step(self.t, DT, self.world)
        pose = self.vehicle.pose
        self.driven += np.hypot(*(pose - before)[:2])
        self.times.append(self.t)
        self.trail.append(pose.copy())
        self.gyro, self.ranges = self.sensors.gyro(self.vehicle.yaw_rate), self.sensors.tof(pose, self.world)
        if self.board:
            self.board.sense(self.gyro, self.ranges)
            if self.world.holes or self.world.tapes:        # only then are the floor sensors fitted
                self.board.floor = self.sensors.floor(pose, self.world)
                self.board.eyes = self.sensors.eyes(pose, self.world)
        if self.n % 5 == 0:
            self.waiting.append((self.n + (USB_LATENCY if self.board else SCAN_LATENCY),
                                 self.sensors.lidar(self.t, self.times[-7:], self.trail[-7:], self.world)))
        if self.waiting and self.waiting[0][0] <= self.n:
            self.scanned(self.waiting.pop(0)[1])

    def scanned(self, scan):
        self.laser.turn(scan)

    def drive(self):
        """The second half: the STM32 works through what it was sent."""
        self.board.run(round(DT * 1000))
        self.vehicle.send(self.t, *self.board.wheels)


class NoCamera:
    """Stands where the camera would: step() hands the pictures over itself, in the room's own time."""
    state, number = 'on', 0

    def picture(self, after=0, wait=0.0):
        time.sleep(wait / 10)


class Simulation(Body):
    """With `stm32`, the car's whole program (rover/car.py) runs in here too, wired to the STM32's. `saved` is a map from
    earlier, `origin` where in the room that began; or `keeper` has it."""
    def __init__(self, *arguments, saved=None, origin=None, keeper=None, **options):
        super().__init__(*arguments, **options)
        self.old_origin = origin
        self.car = Car(lambda: self.board, lambda: self.laser, keeper, camera=NoCamera()) if self.board else None
        self._autonomy = None if self.board else Autonomy(saved)
        if self.car:
            self.car.step(0.0)                     # opens its ports
        self.pictures = []                         # (when it gets there, JPEG)
        self.max_error = 0.0
        self.imagined = 0                          # contacts the autonomy felt that were none
        self.blind = np.zeros(3)                   # gyro + commanded speed only, never corrected

    @property
    def autonomy(self):
        return self._autonomy or self.car.autonomy

    @property
    def origin(self):
        """Where in the room the map's own frame lies."""
        return self.old_origin if self.autonomy.place == 'found' else self.start

    @property
    def link(self):
        return self.car.stm32

    def set_goal(self, x, y):
        """Goal in room coordinates; the autonomy only knows its own map, which starts at the start pose."""
        self.autonomy.set_goal(*compose(inverse(self.origin), (x, y, 0))[:2])

    def error(self):
        """Distance (m) and heading (rad) between where the rover is and where it thinks it is."""
        e = compose(self.origin, self.autonomy.pose) - self.vehicle.pose
        return float(np.hypot(e[0], e[1])), float(abs(wrap(e[2])))

    def scanned(self, scan):
        self.laser.turn(scan) if self.board else self._autonomy.on_scan(scan)

    def step(self):
        a = self.autonomy
        felt = a.felt
        self.move()
        self.blind = compose(self.blind, (a._cmd[0] * 0.9 * DT, 0, a._yaw_rate * DT))
        if self.board:
            if self.n == 60:                       # sticks let go for a second: the autonomy is switched on
                self.board.controller['auto'] = True
            self._film()
            self.car.step(self.t)
            self.drive()
        else:
            a.on_gyro(self.t, self.gyro)
            if self.n % 3 == 0:
                a.on_tof(self.t, self.ranges)
            command = a.control(self.t)
            self.vehicle.send(self.t, command.left, command.right)
        self.imagined += (a.felt - felt) * (self.t - self.vehicle.touched > 1)
        self.max_error = max(self.max_error, self.error()[0])

    def _film(self):
        """The camera, while the car follows what it sees."""
        follower = self.autonomy.follower
        if follower is None or follower.kind != 'lane':
            self.pictures.clear()
            return
        if self.n % PICTURE_EVERY == 0:
            self.pictures.append((self.n + PICTURE_LATENCY, picture(self.world, self.vehicle.pose)))
        if self.pictures and self.pictures[0][0] <= self.n:
            self.car.see(self.pictures.pop(0)[1])

    def run(self, limit):
        while self.t < limit:
            self.step()
            if self.autonomy.state in DONE and self.autonomy.state != 'idle':
                break
        return self.autonomy.state
