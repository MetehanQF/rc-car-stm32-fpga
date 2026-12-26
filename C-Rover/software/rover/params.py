"""Vehicle facts the autonomy relies on, in metres and radians.

Geometry comes from C-Rover/mechanical/rover.py (December 2026).
Robot frame: origin midway between the axles, +x forward, +y left."""
import math

HALF_L, HALF_W = 0.174, 0.158        # 348 x 316 mm with bumpers and fenders
TRACK = 0.260                        # centre to centre of left and right wheels
V_MAX = 0.35                         # 66 rpm on 100 mm wheels
LIDAR_X = -0.045                     # LiDAR mast, on the centre line
LIDAR_Z = 0.256                      # laser plane height: anything lower is invisible to the LiDAR
# The distance sensors in the bumper, from right to left as the STM32 reports them: look angle in degrees, x, y of
# the chip (tof_place and tof_side_place in rover.py), and the reading below which the rover does not drive on. For
# the corner ones that is where something would stand in the way of the fender beside them, with 1.5 cm to spare.
SENSORS = ((-45, 0.163, -0.074, 0.12), (-30, 0.165, -0.031, 0.10), (0, 0.1665, 0.0, 0.15), (30, 0.165, 0.031, 0.10),
           (45, 0.163, 0.074, 0.12))
FITTED = (0, 1, 2, 3, 4)             # (1, 2, 3) while the corner sensors are not mounted
TOF = tuple((math.radians(SENSORS[i][0]), *SENSORS[i][1:3]) for i in FITTED)
TOF_STOP = tuple(SENSORS[i][3] for i in FITTED)
TOF_HALF_FOV = math.radians(10)      # 27 deg is the diagonal field of view; about 20 deg per side
TOF_Z = tuple((0.066, 0.069, 0.069, 0.069, 0.066)[i] for i in FITTED)       # the chips above the floor
TOF_UP = math.radians(6)             # and they look up by this much: what is low vanishes under their sight close by

# Assumption, to be measured on the car: skid steer turns slower than wheel speeds suggest because the
# tyres scrub. The yaw-rate loop corrects the rest, so this only has to be roughly right.
SCRUB = 1.5
