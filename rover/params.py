"""Vehicle facts the autonomy relies on, in metres and radians.

Geometry comes from C-Rover/mechanical/rover.py (repo rc-car-stm32-fpga, December 2026).
Robot frame: origin midway between the axles, +x forward, +y left."""
import math

HALF_L, HALF_W = 0.174, 0.158        # 348 x 316 mm with bumpers and fenders
TRACK = 0.260                        # centre to centre of left and right wheels
V_MAX = 0.35                         # 66 rpm on 100 mm wheels
LIDAR_X = -0.045                     # LiDAR mast, on the centre line
LIDAR_Z = 0.256                      # laser plane height: anything lower is invisible to the LiDAR
# The chips sit 7.5 mm behind the bumper's face, along the look angle (tof_place in rover.py).
TOF = tuple((math.radians(a), x, y) for a, x, y in
            ((-30, 0.165, -0.031), (0, 0.1665, 0.0), (30, 0.165, 0.031)))                # look angle, x, y
TOF_HALF_FOV = math.radians(10)      # 27 deg is the diagonal field of view; about 20 deg per side

# Assumption, to be measured on the car: skid steer turns slower than wheel speeds suggest because the
# tyres scrub. The yaw-rate loop corrects the rest, so this only has to be roughly right.
SCRUB = 1.5
