"""Simulated sensors. Rates, range and field of view follow the datasheets; the noise figures are
assumptions, on the pessimistic side, until the real parts can be measured."""
import numpy as np

from rover.interface import LidarScan
from rover.geometry import transform
from rover.params import EYES, FLOOR, LIDAR_X, TOF, TOF_HALF_FOV, TOF_UP, TOF_Z

BEAMS, SCAN_TIME = 500, 0.1               # RPLIDAR C1: 5000 samples/s at 10 turns/s, 0.72 deg apart
LIDAR_MIN, LIDAR_MAX = 0.05, 12.0
LIDAR_NOISE, LIDAR_DROPOUT = 0.012, 0.02
TOF_MAX = 1.3                # in the short distance mode the STM32 sets


class Sensors:
    def __init__(self, rng):
        self.rng = rng
        self.gyro_bias = rng.uniform(-0.05, 0.05)            # up to ~3 deg/s, usual for an MPU6050
        self.gyro_scale = 1 + rng.uniform(-0.02, 0.02)
        self.lidar_noise, self.lidar_bias, self.lidar_dropout = LIDAR_NOISE, 0.0, LIDAR_DROPOUT
        self.tof_noise = 1.0
        self.tof_sight = np.repeat(TOF_Z, 9), np.tan(TOF_UP - TOF_HALF_FOV)      # the lower edge of what they see
        self.eye_floor, self.eye_tape = rng.uniform(350, 900), rng.uniform(1900, 2600)        # us; what Pololu measured is 2500 on black
        self.eye_gain = rng.uniform(0.88, 1.12, len(EYES))
        self.angles = -np.arange(BEAMS) * 2 * np.pi / BEAMS  # spins clockwise
        self.offsets = (np.arange(BEAMS) + 1 - BEAMS) / BEAMS * SCAN_TIME

    def gyro(self, yaw_rate):
        self.gyro_bias += 1e-5 * self.rng.standard_normal()
        return yaw_rate * self.gyro_scale + self.gyro_bias + 0.008 * self.rng.standard_normal()

    def tof(self, pose, world):
        c, s = np.cos(pose[2]), np.sin(pose[2])
        fan = np.linspace(-1, 1, 9) * TOF_HALF_FOV
        o = np.array([(pose[0] + c * x - s * y, pose[1] + s * x + c * y) for _, x, y in TOF])
        a = np.concatenate([pose[2] + look + fan for look, _, _ in TOF])
        r = world.cast(np.repeat(o, 9, 0), a, low=True, under=self.tof_sight).reshape(len(TOF), 9).min(1)
        r = r + self.rng.standard_normal(len(TOF)) * self.tof_noise * (0.005 + 0.01 * np.minimum(r, TOF_MAX))
        return np.where(r > TOF_MAX, np.inf, np.maximum(r, 0.0))

    def floor(self, pose, world):
        """Right corner, middle, left corner. The middle sees a floor as long as one of its four eyes does."""
        spots = np.array([FLOOR[0], *((FLOOR[1][0], y) for y in (-0.032, -0.014, 0.014, 0.032)), FLOOR[2]])
        there = ~world.over_hole(transform(pose, spots))
        return int(there[0]), int(there[1:5].any()), int(there[5])

    def eyes(self, pose, world):
        """Microseconds for each of the line sensor's eyes, from right to left. Each sees a spot about 8 mm across."""
        side, along = np.meshgrid(np.linspace(-0.004, 0.004, 5), (-0.003, 0.0, 0.003))
        spots = np.stack([np.full(len(EYES) * side.size, FLOOR[1][0]) + np.tile(along.ravel(), len(EYES)),
                          np.repeat(EYES, side.size) + np.tile(side.ravel(), len(EYES))], -1)
        at = transform(pose, spots)
        on = (world.off_tape(at) < 0) if world.tapes else np.zeros(len(at), bool)
        boards = self.eye_floor * (1 + 0.12 * np.sin(np.floor(at[:, 0] / 0.14) * 12.9898 + np.floor(at[:, 1] / 1.2) * 78.233))
        light = (1 / np.where(on, self.eye_tape, boards)).reshape(len(EYES), -1).mean(1)
        return self.eye_gain / light * (1 + 0.03 * self.rng.standard_normal(len(EYES)))

    def lidar(self, t, times, poses, world):
        """The head turns while the car moves, so every beam starts from its own pose."""
        poses = np.array(poses)
        heading = np.unwrap(poses[:, 2])
        at = t + self.offsets
        x, y, th = (np.interp(at, times, k) for k in (poses[:, 0], poses[:, 1], heading))
        o = np.stack([x + np.cos(th) * LIDAR_X, y + np.sin(th) * LIDAR_X], -1)
        r = world.cast(o, th + self.angles + self.rng.standard_normal(BEAMS) * 0.003)
        r = r + self.rng.standard_normal(BEAMS) * self.lidar_noise + self.lidar_bias
        r[(r < LIDAR_MIN) | (r > LIDAR_MAX) | (self.rng.random(BEAMS) < self.lidar_dropout)] = np.nan
        return LidarScan(t, self.angles, r, self.offsets)
