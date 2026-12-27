"""What the autonomy needs from a vehicle, real or simulated.

A driver feeds sensor data in with timestamps from one monotonic clock and applies the returned command:

    on_gyro(t, yaw_rate)      GY-87, rad/s, 50 Hz
    on_tof(t, ranges)         the VL53L1X in params.TOF, metres, inf when nothing is in range; 20 Hz, and only
                              when every one of them works
    on_scan(scan)             one LiDAR revolution
    on_motors(t, left, right, engaged, limit)   from the STM32, 10 Hz
    on_floor(t, floor)        is there a floor under the right corner, the middle, the left corner? None: no sensor
    control(t) -> TrackCommand

rover/stm32.py calls all of them but on_scan. on_motors tells what the wheels are really given (-1..1), whether that comes from here (engaged), and the
fastest that is allowed (0..1, the controller's speed switch). While somebody else drives, control() asks for
standstill and the goal is kept. A driver without an STM32, such as the plain simulator, leaves it out.

There are no wheel encoders on the car, so none are assumed here."""
from dataclasses import dataclass

import numpy as np


@dataclass
class LidarScan:
    t: float                 # time of the last beam
    angles: np.ndarray       # robot frame, counter-clockwise, 0 = forward
    ranges: np.ndarray       # metres, nan where there was no return
    offsets: np.ndarray      # each beam's time relative to t (<= 0)


@dataclass
class TrackCommand:
    left: float = 0.0        # -1..1, fraction of full speed of the left pair of wheels
    right: float = 0.0
