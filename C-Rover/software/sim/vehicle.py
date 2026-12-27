"""The car's body: four wheels on two motor channels, skid steer. Every number here is hidden from the
autonomy, and varies from room to room the way a real car varies with battery, floor and motors."""
import numpy as np

from rover.geometry import transform
from rover.params import HALF_L, HALF_W, TRACK, V_MAX, WHEEL_X

COMMAND_DELAY = 0.06          # Pi -> STM32 -> driver
WATCHDOG = 0.30               # the STM32 stops the motors when the Pi goes quiet (docs/kumanda.md)


WHEELS = np.array([(x, y) for x in (WHEEL_X, -WHEEL_X) for y in (TRACK / 2, -TRACK / 2)])


class Vehicle:
    def __init__(self, pose, rng):
        self.pose = np.array(pose, float)
        self.rng = rng
        gain = rng.uniform(0.80, 1.0)                                    # battery level, load
        self.gain = gain * (1 + rng.uniform(-0.05, 0.05, 2))             # left, right
        self.scrub = rng.uniform(1.25, 1.9)
        self.pivot_x = rng.uniform(-0.03, 0.03)                          # where it really turns about
        self.lag = rng.uniform(0.10, 0.18)
        self.wheels = np.zeros(2)
        self.slip = np.zeros(2)
        self.slip_size = 0.05
        self.yaw_rate = 0.0
        self.queue = []
        self.command = np.zeros(2)
        self.heard = -1.0
        self.touching = False
        self.touched = -np.inf                                           # when last
        self.collisions = self.kicked = 0
        self.fallen = False                                              # a wheel went over an edge: that is the end of it
        self.gives = False                                               # held by something, does it still turn about it?

    def send(self, t, left, right):
        self.queue.append((t + COMMAND_DELAY, left, right))

    def step(self, t, dt, world):
        while self.queue and self.queue[0][0] <= t:
            self.heard, left, right = self.queue.pop(0)
            self.command = np.clip([left, right], -1, 1)
        if t - self.heard > WATCHDOG:
            self.command = np.zeros(2)
        if self.fallen:
            self.yaw_rate, self.wheels = 0.0, np.zeros(2)
            return
        target = np.where(np.abs(self.command) < 0.08, 0, self.command) * V_MAX * self.gain
        self.wheels += (target - self.wheels) * (1 - np.exp(-dt / self.lag))
        self.slip += -self.slip * dt / 0.5 + self.slip_size * np.sqrt(2 * dt / 0.5) * self.rng.standard_normal(2)
        left, right = self.wheels
        v = (left + right) / 2 * (1 + self.slip[0])
        w = (right - left) / (TRACK * self.scrub) * (1 + self.slip[1])
        th = self.pose[2] + w * dt / 2
        side = -w * self.pivot_x
        new = self.pose + np.array([v * np.cos(th) - side * np.sin(th), v * np.sin(th) + side * np.cos(th), w]) * dt
        if world.hits_box(new, HALF_L, HALF_W):
            if not self.touching:
                if world.hits_box(new, HALF_L, HALF_W, True) and (not world.movers or abs(v) > 0.02 or abs(w) > 0.1):
                    self.collisions += 1
                else:                                                    # somebody walked into it
                    self.kicked += 1
            self.touching, self.touched = True, t
            self.yaw_rate = 0.0
            if self.gives:                                               # pushed at one corner, the car swings round it
                swing = w + 0.4 * np.sign(np.sin(3 * t)) * abs(v) / 0.3
                turned = self.pose + (0, 0, swing * dt)
                if not world.hits_box(turned, HALF_L, HALF_W):
                    self.pose, self.yaw_rate = turned, swing
        else:
            self.touching = False
            self.pose = new
            self.yaw_rate = w
        if world.holes and world.over_hole(transform(self.pose, WHEELS)).any():
            self.fallen = True
