"""Vehicle facts the autonomy relies on, in metres and radians.

Geometry comes from C-Rover/mechanical/rover.py (December 2026).
Robot frame: origin midway between the axles, +x forward, +y left.

What only the finished car can tell is in MEASURES: the panel writes corrected values into the file ROVER_SETUP_FILE
names, and they count from the program's next start. Without that variable, as in the tests, the values here do."""
import json
import math
import os

import numpy as np

# value, smallest, largest; lengths in millimetres and angles in degrees, as one measures them
MEASURES = {
    'wheel': (100, 80, 130),             # diameter with the tyre
    'rpm': (66, 40, 120),                # of a wheel at full power
    'track': (260, 200, 320),            # centre to centre of left and right wheels
    # Assumption, to be measured on the car: skid steer turns slower than wheel speeds suggest because the tyres
    # scrub. The yaw-rate loop corrects the rest, so this only has to be roughly right.
    'scrub': (1.5, 1.0, 3.0),
    'lidar_yaw': (0, -180, 180),         # how far the LiDAR's triangle looks to the left of straight ahead
    'camera_tilt': (20, 0, 35),          # downwards
    'corners': (1, 0, 1),                # are the two corner sensors mounted?
}


def sensible(asked):
    """The measures out of `asked` that can be true."""
    good = {}
    for name, (usual, low, high) in MEASURES.items():
        v = asked.get(name)
        if isinstance(v, (int, float)) and math.isfinite(v) and low <= v <= high:
            good[name] = v
    return good


def _stored():
    try:
        with open(os.environ['ROVER_SETUP_FILE']) as f:
            return sensible(json.load(f))
    except (KeyError, OSError, ValueError, AttributeError):
        return {}


MEASURED = {**{name: usual for name, (usual, _, _) in MEASURES.items()}, **_stored()}

HALF_L, HALF_W = 0.174, 0.158        # 348 x 316 mm with bumpers and fenders
TRACK = MEASURED['track'] / 1000
V_MAX = 0.35                         # 66 rpm on 100 mm wheels
if (MEASURED['wheel'], MEASURED['rpm']) != (100, 66):
    V_MAX = math.pi * MEASURED['wheel'] / 1000 * MEASURED['rpm'] / 60
LIDAR_X = -0.045                     # LiDAR mast, on the centre line
LIDAR_Z = 0.256                      # laser plane height: anything lower is invisible to the LiDAR
# The distance sensors in the bumper, from right to left as the STM32 reports them: look angle in degrees, x, y of
# the chip (tof_place and tof_side_place in rover.py), and the reading below which the rover does not drive on. For
# the corner ones that is where something would stand in the way of the fender beside them, with 1.5 cm to spare.
SENSORS = ((-45, 0.163, -0.074, 0.12), (-30, 0.165, -0.031, 0.10), (0, 0.1665, 0.0, 0.15), (30, 0.165, 0.031, 0.10),
           (45, 0.163, 0.074, 0.12))
FITTED = (0, 1, 2, 3, 4) if MEASURED['corners'] else (1, 2, 3)
TOF = tuple((math.radians(SENSORS[i][0]), *SENSORS[i][1:3]) for i in FITTED)
TOF_STOP = tuple(SENSORS[i][3] for i in FITTED)
TOF_HALF_FOV = math.radians(10)      # 27 deg is the diagonal field of view; about 20 deg per side
TOF_Z = tuple((0.066, 0.069, 0.069, 0.069, 0.066)[i] for i in FITTED)       # the chips above the floor
TOF_UP = math.radians(6)             # and they look up by this much: what is low vanishes under their sight close by

# Where the floor is watched, under the front bumper: right corner, middle, left corner. The front wheels touch it 11 cm
# ahead of the middle of the car; what the STM32 needs to stop them has to fit in between.
FLOOR = ((0.165, -0.130), (0.162, 0.0), (0.165, 0.130))
WHEEL_X = 0.110
# The line sensor's eyes, from right to left: how far to the left of the middle. They sit where FLOOR's middle does.
EYES = np.arange(-3.5, 4) * 0.009525
LINE_SPEED, LANE_SPEED = 0.22, 0.22  # m/s along a line under the bumper, and between two lines the camera sees
SCRUB = MEASURED['scrub']
LIDAR_YAW = math.radians(MEASURED['lidar_yaw'])
CAMERA_X, CAMERA_Z = 0.074, 0.24     # the lens: ahead of the middle, above the floor
CAMERA_TILT, CAMERA_WIDE = MEASURED['camera_tilt'], 66         # degrees; Camera Module 3 sees 66 degrees across
