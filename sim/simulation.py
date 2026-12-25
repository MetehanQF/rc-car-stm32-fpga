"""Runs the autonomy in a room and keeps score against the truth."""
import numpy as np

from rover.autonomy import DONE, Autonomy
from rover.geometry import compose, inverse, wrap
from rover.stm32 import Stm32

from .sensors import Sensors
from .stm32 import Board
from .vehicle import Vehicle

DT = 0.02
SCAN_LATENCY = 2              # steps between the end of a turn and the scan reaching the autonomy


class Simulation:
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
        self.autonomy = Autonomy()
        self.t, self.n = 0.0, 0
        self.board = Board() if stm32 else None    # the real driving logic between the autonomy and the motors
        self.link = Stm32(self.board, self.autonomy, 0.0) if stm32 else None
        self.times, self.trail = [0.0], [self.start.copy()]
        self.waiting = []
        self.driven = 0.0
        self.max_error = 0.0
        self.blind = np.zeros(3)                   # gyro + commanded speed only, never corrected

    def set_goal(self, x, y):
        """Goal in room coordinates; the autonomy only knows its own map, which starts at the start pose."""
        self.autonomy.set_goal(*compose(inverse(self.start), (x, y, 0))[:2])

    def error(self):
        """Distance (m) and heading (rad) between where the rover is and where it thinks it is."""
        e = compose(self.start, self.autonomy.pose) - self.vehicle.pose
        return float(np.hypot(e[0], e[1])), float(abs(wrap(e[2])))

    def step(self):
        self.n += 1
        self.t = self.n * DT
        before = self.vehicle.pose
        self.vehicle.step(self.t, DT, self.world)
        pose = self.vehicle.pose
        self.driven += np.hypot(*(pose - before)[:2])
        self.times.append(self.t)
        self.trail.append(pose.copy())
        a = self.autonomy
        gyro = self.sensors.gyro(self.vehicle.yaw_rate)
        if self.board is None:
            a.on_gyro(self.t, gyro)
            if self.n % 3 == 0:
                a.on_tof(self.t, self.sensors.tof(pose, self.world))
        else:                                      # the same through the STM32's program and the serial line
            self.board.sense(gyro, self.sensors.tof(pose, self.world))
        self.blind = compose(self.blind, (a._cmd[0] * 0.9 * DT, 0, a._yaw_rate * DT))
        if self.n % 5 == 0:
            self.waiting.append((self.n + SCAN_LATENCY,
                                 self.sensors.lidar(self.t, self.times[-7:], self.trail[-7:], self.world)))
        if self.waiting and self.waiting[0][0] <= self.n:
            a.on_scan(self.waiting.pop(0)[1])
        if self.board is None:
            cmd = a.control(self.t)
            self.vehicle.send(self.t, cmd.left, cmd.right)
        else:
            if self.n == 60:                       # sticks let go for a second: the autonomy is switched on
                self.board.controller['auto'] = True
            self.link.receive(self.t)
            self.link.send(a.control(self.t))
            self.board.run(round(DT * 1000))
            self.vehicle.send(self.t, *self.board.wheels)
        self.max_error = max(self.max_error, self.error()[0])

    def run(self, limit):
        while self.t < limit:
            self.step()
            if self.autonomy.state in DONE and self.autonomy.state != 'idle':
                break
        return self.autonomy.state
