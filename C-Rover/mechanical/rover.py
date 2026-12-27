"""Rover chassis, concept 2: angular body, four wheels, four JGB37-520 motors
(skid steer, each BTS7960 drives one side's pair in parallel).

    python C-Rover/mechanical/rover.py      -> C-Rover/mechanical/cikti/*.step, *.stl

Axes: x = length, +x = front; y = width, +y = left side; z = up, z = 0 is
the ground. All sizes in mm. Values marked !! are assumptions to be replaced
with measurements.

Every printable part must fit the Bambu Lab P2S (256 x 256 x 256 mm);
the script checks this and stops if a part does not fit.
"""
import math
import os

import cadquery as cq

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cikti")
BED = 250.0                                   # usable bed (256 minus margin)

# ------------------------------------------------------------- wheels, motors
WHEEL_D, WHEEL_W = 100.0, 40.0                # printed wheel: TPU tyre outer diameter and width
TYRE_ID, TYRE_BASE, LUG_H = 70.0, 94.0, 3.0   # tyre inner diameter (on the rim), tread base, lug height
RIM_FLANGE, RIM_WALL = 80.0, 6.0              # rim flange diameter, barrel wall
HUB_PCD, HUB_SCREW = 19.0, 3.4                # same 6 x M3 pattern as the current metal flange coupling
# Pololu PL-1999 hub (drawing 1999): flange 25.4 x 5 with 6 x M3 on R9.5, collar 12 x 4.2, 6 mm bore,
# a set screw in the flange and one in the collar. Collar towards the motor so the shaft fills the hub.
HUB_FLANGE, HUB_COLLAR = (25.4, 5.0), (12.0, 4.2)
WHEELBASE = 220.0                             # front axle x = +110, rear x = -110
AXLE_Z = WHEEL_D / 2
# JGB37-520 12 V 66 rpm, from the datasheet: gearbox 37, can 33, gearbox 26.5 + can 22.7 + terminals 3.5,
# shaft boss 6 high, D shaft 15.5 long, 6 x M3 evenly spaced on a 31 circle around the gearbox centre
MOTOR_D = 37.0
MOTOR_L = 77.0                                # 52.7 without encoder; the bay leaves room for the encoder version
MOTOR_SHAFT_OFF = 7.0                         # output shaft is 7 off the gearbox centre; the motor sits above it
MOTOR_PCD, MOTOR_SCREW = 31.0, 3.4
SHAFT_HOLE = 12.8                             # shaft boss (~12) passes through the wall

# ------------------------------------------------------------- hull (lower body)
HULL_L, HULL_W = 300.0, 190.0
HULL_Z0, HULL_Z1 = 35.0, 127.0                # underside and top edge (inside: 84 mm, battery stands upright)
WALL, FLOOR = 3.0, 3.0
NOSE = 25.0                                   # length of the sloped skid plate at each end
TOP_CHAMFER = 8.0
SPLIT_X = -45.0                               # hull and deck are printed in two pieces, joined here
FLANGE_W, FLANGE_T = 10.0, 6.0                # joint flange at the split
WHEEL_GAP = 12.0                              # hull side to wheel inner face

# ------------------------------------------------------------- deck, canopy, top
DECK_T = 3.0
CAN_X0, CAN_X1 = -100.0, 120.0                # canopy footprint along x (room for straight USB plugs)
CAN_W = 156.0                                 # deck screws at y = 81 stay just outside it
CAN_H = 58.0
CAN_WALL = 2.4
# the cabin bolts down through tabs outside its walls: M3 x 12 from above through the tab into a boss
# under the deck (2.5 mm pilot), so the cabin comes off with four screws from outside
CAN_TAB_X, CAN_TAB_Y = (CAN_X0 + 20, CAN_X1 - 25), CAN_W / 2 + 7.5
CAN_TAB_BOSS = (4.5, 9.0)                     # boss under the deck: radius, depth below the deck
MAST_X, MAST_H = -45.0, 32.0                  # LiDAR mast on the canopy roof
# the mast's flange rests on the roof, 4 x M3 x 8 come up through the roof from inside the cabin
MAST_FLANGE = (28.0, 44.0, 6.0)
MAST_SCREWS = tuple((dx, dy) for dx in (-10.0, 10.0) for dy in (-17.0, 17.0))
# the LiDAR cable leaves the back of its base (datasheet fig. 2-4) and ends in an XH2.54-5P plug
# (14.9 x 5.8): it runs in a groove under the LiDAR to a passage down the mast that the plug fits through
LIDAR_CABLE, LIDAR_GROOVE = (8.0, 17.0), (6.0, 4.0)   # passage x by y; groove width, depth
RACK_LEG = 9.0                                # the four corner legs of the roof rack take an M3 x 12 from inside the cabin
LIDAR = (55.6, 55.6, 41.3)                    # RPLIDAR C1 (datasheet fig. 4-1): 4 x M2.5 on 43 x 43, max 4 deep
LIDAR_HOLES, LIDAR_SCAN_Z = 43.0, 29.8        # hole square; laser plane above the LiDAR's base
LIDAR_PLATE = 6.5                             # mast top plate: an M2.5 x 10 from below goes 3.5 mm into the LiDAR
# Camera Module 3 / NoIR (RP-008153 drawing): 25 x 23.862 board, 4 x M2 (2.2) on 21 x 12.5, lens level with
# one hole pair and centred across, 66 x 41 deg field of view. Mounted upside down (flip the image in
# software) so the ribbon leaves downwards straight into the roof. The plate tilts on an M3 pivot.
CAM_TILT = 20.0                               # down from horizontal; 0..35 by loosening the pivot screw
CAM_PIVOT = (74.0, 12.0)                      # pivot x, height above the roof
CAM_LENS_Z = 18.0                             # lens above the pivot
CAM_PLATE_W, CAM_EAR_T = 27.0, 3.5            # pivot grip 35 mm + lock nut: an M3 x 40 is long enough
FENDER_T = 3.0
FENDER_MOUTH = 53.0                           # radius of the arch cut in the outer lip: the wheel slides straight in

# ------------------------------------------------------------- bumpers, sensors
BUMP_D = 24.0                                 # bumper depth in front of the hull
BUMP_Z0 = HULL_Z0 + 12
BUMP_Z1 = BUMP_Z0 + 46
BUMP_SIDE_GAP = 0.5                           # each side, to the fenders' ends
BUMP_SCREW_Y = (-85.0, -60.0, 60.0, 85.0)     # bumper to hull, kept clear of the sensors and the XT60 opening
# Pololu VL53L1X carrier (drawing irs11a): 12.7 x 17.8 board, chip 6.9 from the header edge, 2 x M2 holes
# 2.5 from the other edge, 12.7 apart. The board stands upright behind the bumper face, chip forwards.
TOF = ((-30.0, -35.0), (0.0, 0.0), (30.0, 35.0))   # (look angle, y on the bumper face) for the three sensors
TOF_Z = BUMP_Z0 + 23                          # 70 above the ground
TOF_TILT = 6.0                                # looks slightly up so the 27 deg cone stays off the floor
TOF_WALL = 7.5                                # printed wall in front of the chip; a cone-shaped window opens through it
TOF_HOLE_V, TOF_HOLE_W = 3.3, 6.35            # M2 holes from the chip: sideways, up/down
# Second pair, for the floor beside the front corners that the three above miss (the LiDAR looks over anything
# lower than 256 mm). They sit in small pods between the bumper screws at y = 60 and 85, below the lamps.
# 45 deg is the widest clear view: at 50 the cone brushes the fender's front tip, at 60 it looks right at it.
TOF_SIDE = (45.0, 13.0, 74.0, BUMP_Z0 + 19)   # look angle, chip in front of the hull end, |y|, z
TOF_SIDE_WALL = 4.5                           # wall in front of the chip
TOF_VIEW = 13.5                               # half of the 27 deg cone, kept clear of the whole vehicle
POD_Z1, POD_ROOF = BUMP_Z0 + 31, 1.6          # top of the pods (the lamp holes start 2.4 above), roof thickness
TOF_FENDER_VIEW = 16.5                        # the front fenders' tips are cut back to this half angle around that view
# FC-51 infrared switches that look down in front of the front wheels, so the car stops at a stair before a wheel is
# over it. Each hangs on its own arm bolted under the bumper's floor, in the 14 mm between the tyre and the front end.
# !! board 32 x 14 is the common size, no drawing found; LED length and the parts' height are guesses: measure.
CLIFF_BOARD, CLIFF_Y = (14.0, 32.0, 1.6), 130.0   # board width, length, thickness; |y|, the middle of the tyre
CLIFF_X, CLIFF_Z = 163.2, 30.0                    # back of the holder (the tyre ends at 160), board's lower edge
CLIFF_LED, CLIFF_PARTS = 9.0, 6.8                 # LEDs below the board's edge, parts in front of the board
CLIFF_BACK, CLIFF_FRONT = 2.4, 168.0              # back plate thickness; front plane, which lies on the print bed
CLIFF_SCREWS = ((154.0, 86.0), (156.0, 68.0))     # M3 x 10 up through the bumper's floor, nuts inside the bumper
# Pololu QTR-8RC (drawing irs02a): 74.9 x 12.7 board, sensors along one long edge, header strip and
# M2 holes along the other; the two end holes are 69.85 apart
QTR = (74.93, 12.7, 1.6)
QTR_HOLE_Y = 34.925
# GY-87 (MPU6050 + HMC5883L + BMP180): 22 x 17 board; no reliable hole drawing, so it drops into a pocket
IMU = (22.0, 17.0)
IMU_POS = (70.0, 58.0)                        # on the deck beside the STM32, away from motor and battery wires
IMU_SCREW_DX = 18.0                           # holder screws either side of the pocket; the heads clear its walls
# power: KCD2 rocker and the 5x20 panel fuse holder on the rear face above the bumper, the e-stop on the deck
SWITCH = (19.2, 13.2)                         # KCD2: 21 x 15 bezel, 21.7 deep -> 19.2 x 13.2 panel cut-out (y x z)
SWITCH_PANEL = 1.5                            # wall thinned around it so the snap clips catch
SWITCH_Y, FUSE_Y = 25.0, -20.0                # rear face; the fuse stays clear of the e-stop under the deck
FUSE_D = 13.0
# lamps: 5 mm LEDs pushed in from inside the bumper; the flange stops on the wall and the dome stands out.
# Four per corner, outermost first -- front: amber signal, white, white, 850 nm IR; rear: amber signal, red,
# red, white reverse. Wired in prototype 03 (docs/prototip-03-plani.md); the holes are printed now.
LAMP_D, LAMP_FLANGE = 5.2, (5.8, 1.0)         # hole (snug on a 5 mm LED), LED flange diameter and thickness
LAMP_Y = (82.0, 74.0, 66.0, 58.0)             # |y| of the LEDs at each corner, between the bumper screws
LAMP_Z = BUMP_Z0 + 36                         # 83 above the ground, clear of the bumper screws at 70
ESTOP_D, ESTOP_POS = 22.5, (-122.0, -55.0)        # Gwest A5-01ZS: 22 mm panel hole, 40 mm mushroom, twist release
DECK_SCREW_X = (125.0, SPLIT_X + 18, SPLIT_X - 14, -125.0)   # deck lid screws, two per piece edge
DECK_SCREW_Y = 81.0
PILOT = 2.5                                   # M3 self-tap / heat-set insert pilot

# ------------------------------------------------------------- electronics (stand-ins)
BATTERY = (85.0, 55.0, 80.0)                  # 3S2P 18650 + BMS; the bay in the hull is sized for 85 x 55
# the leads leave the 85 x 55 face, so the pack is turned to put that face forwards: it stands 85 tall
# (4 mm under the lid), 80 long, pushed to the front of the bay by a spacer on the hatch; the XT60 pair
# lies in the free space between the battery and the front motors
BATTERY_FIT = (80.0, 55.0, 85.0)
HATCH_RIM, HATCH_T = 5.0, 3.0                 # battery hatch in the floor: rim width, plate thickness
BATTERY_X = 15.0                              # battery sits a little forward, regulators behind it
DRIVER = (50.0, 50.0, 43.0)                   # BTS7960 with heatsink
DRIVER_POST_H = 20.0                          # measured: heatsink bottom to PCB underside; the posts hold the PCB there
DRIVER_SINK_W = 31.0                          # heatsink sits on the floor between the posts (no wider than the old bosses allowed)
# regulators sit on small printed trays screwed to fixed floor posts, so the hull does not depend on
# their hole patterns: (size x, y, z), tray centre, post height, module holes relative to its centre
# LM2596: two diagonal holes 30.6 x 16 apart (6 mm from the ends); the tray has all four corners so the
# board fits either way round. XL4016: Handsontec WM-015J drawing, 4 x M3 on 54.6 x 34.1; the space
# kept is the larger digital-display board (65 x 48) -- check its holes before printing that tray.
REGS = {
    "lm2596": ((43.0, 21.0, 14.0), (-68.0, 35.0), 7.0,
               ((15.3, 8.0), (-15.3, -8.0), (15.3, -8.0), (-15.3, 8.0))),
    "xl4016": ((48.0, 65.0, 28.0), (-65.0, -28.0), 8.0,
               ((17.05, 27.3), (-17.05, 27.3), (17.05, -27.3), (-17.05, -27.3))),
}
TRAY_T, TRAY_EAR, TRAY_STANDOFF = 3.0, 8.0, 4.0
# STM32F4DISCOVERY has no mounting holes (ST UM1472 fig. 5: only header pins), so it sits in a printed
# holder screwed to the deck: 66 x 97, double-sided headers 6.33 in from the long edges -> rests on a ring
# under its edges, held by snap tongues. The jumpers go on the long pins underneath (the ones on top are short and
# work loose), so the board stands high enough for their 14 mm housings and the bend of the wires.
STM32_BOARD, STM32_POS, STM32_LIFT = (66.0, 97.0), (70.0, -10.0), 25.0
STM32_PLUG = 16.5                             # jumper housings, below the board
# Raspberry Pi 5 on its own (Raspberry Pi mechanical drawing RP-008347): 85 x 56 board, 4 x M2.5 holes on 58 x 49,
# 3.5 in from the edges, starting at the microSD end. USB and Ethernet face forwards, 3 past the board, with ~37 mm
# to the STM32 for straight plugs; the USB-C edge looks right (-y), the 40-pin header left (+y), microSD to the rear.
# The holder uses the deck holes and the cable opening made for the earlier 87 x 130 kit, so the lid stays as printed.
PI, PI_POS, PI_LIFT = (85.0, 56.0, 1.6), (-46.0, 4.0), 16.0   # board, its centre, underside above the deck
PI_HOLE, PI_PITCH = 3.5, (58.0, 49.0)
PI_COOLER = 25.0                                              # room above the board; the official Active Cooler is 13.7
                                                              # over all (RP-008187), its two push pins stick out below
PI_COOLER_PINS = ((3.5, 9.5), (61.5, 46.5))                   # 3 mm holes, 6 in from two of the corner holes
PI_SCREWS = ((4.5, 64.0), (4.5, -64.0), (-77.5, 40.0), (-77.5, -40.0))
PI_WIRE_HOLE = (-93.8, -49.0)                                 # deck opening, up from the XL4016
PI_FLOOR = 3.0                                                # holder's floor
PI_LATCH_T, PI_LATCH_LIP = 2.4, 2.0                           # latch beam thickness, lip over the board's edge
# ESP32 DevKit V1 (30 pins), the radio bridge: on the deck behind the cabin, so the antenna is in the open and
# the USB socket is reached without taking anything off. !! 28.5 x 51.5 is the common size, clones vary: measure.
# The pins are 1.5 mm from the long edges, so the board rests on its two ends only, pins and jumpers hang down
# between them. Antenna end towards the e-stop, USB towards the left side (+y).
ESP, ESP_POS, ESP_LIFT = (28.5, 51.5, 1.6), (-121.5, 22.0), 22.0
ESP_PLAY, ESP_LEDGE, ESP_END = 0.5, 4.0, 8.0                  # pocket play, support under each end, block beyond it
ESP_LID_GAP, ESP_LID_T = 5.5, 2.0                             # room above the board, lid thickness
ESP_SCREW_DX = 11.0                                           # lid screws, either side of the USB plug
# Pull-down board: a 16 x 30 piece of perfboard with 5 x 10 kohm to GND (4 PWM lines, 1 EN line)
RES, RES_POS, RES_LIFT, RES_DY = (16.0, 30.0, 1.6), (106.5, 58.0), 3.6, 12.0


def box(lx, ly, lz, x=0.0, y=0.0, z=0.0):
    return cq.Workplane("XY").box(lx, ly, lz, centered=(True, True, False)).translate((x, y, z))


def cyl(r, h, pnt, d):
    return cq.Workplane("XY").add(cq.Solid.makeCylinder(r, h, cq.Vector(*pnt), cq.Vector(*d)))


def side_profile(z0, z1, half_l, nose, width):
    """Hull side profile (x, z) with sloped skid plates at both ends, extruded across y."""
    pts = [(-half_l + nose, z0), (half_l - nose, z0), (half_l, z0 + nose),
           (half_l, z1), (-half_l, z1), (-half_l, z0 + nose)]
    return cq.Workplane("XZ").polyline(pts).close().extrude(width / 2, both=True)


# ------------------------------------------------------------- hull
def hull():
    outer = side_profile(HULL_Z0, HULL_Z1, HULL_L / 2, NOSE, HULL_W)
    outer = outer.edges("|Y and >Z").chamfer(TOP_CHAMFER)
    body = outer.faces(">Z").shell(-WALL)          # even walls, also along the top chamfers, so the lid has a ledge

    # motor pads: thickened wall around each motor, shaft hole, 6 screw holes
    motor_z = AXLE_Z + MOTOR_SHAFT_OFF
    for sx in (1, -1):
        for sy in (1, -1):
            x = sx * WHEELBASE / 2
            yw = sy * (HULL_W / 2 - WALL)
            pad = box(50, 6, motor_z + 25 - HULL_Z0, x, yw - sy * 3, HULL_Z0)
            body = body.union(pad)
            cradle = box(MOTOR_D * 0.8, MOTOR_L - 10, motor_z - HULL_Z0 - FLOOR,
                         x, sy * (HULL_W / 2 - WALL - 6 - (MOTOR_L - 10) / 2), HULL_Z0 + FLOOR)
            cradle = cradle.cut(cyl(MOTOR_D / 2 + 0.3, MOTOR_L + 30, (x, sy * (HULL_W / 2 + 5), motor_z), (0, -sy, 0)))
            body = body.union(cradle)
            body = body.cut(cyl(SHAFT_HOLE / 2, 20, (x, sy * (HULL_W / 2 + 5), AXLE_Z), (0, -sy, 0)))
            for k in range(6):                # around the gearbox centre; two holes level with it
                a = math.radians(60 * k)
                body = body.cut(cyl(MOTOR_SCREW / 2, 20,
                                    (x + MOTOR_PCD / 2 * math.cos(a), sy * (HULL_W / 2 + 5),
                                     motor_z + MOTOR_PCD / 2 * math.sin(a)), (0, -sy, 0)))

    # battery bay: opening in the floor closed by a screwed hatch, a rim that guides the battery
    ox, oy = BATTERY[0] + 4, BATTERY[1] + 4
    rim = box(ox + 2 * HATCH_RIM, oy + 2 * HATCH_RIM, 8, BATTERY_X, 0, HULL_Z0 + FLOOR).cut(box(ox, oy, 20, BATTERY_X, 0, HULL_Z0))
    body = body.union(rim).cut(box(ox, oy, FLOOR + 2, BATTERY_X, 0, HULL_Z0 - 1))
    for hx, hy in hatch_screws():
        body = body.cut(cyl(1.25, 10, (hx, hy, HULL_Z0 - 1), (0, 0, 1)))       # M3 heat-set insert / self-tap
    # BTS7960 posts: the PCB is screwed on top of them, the heatsink sits on the floor in between
    for sy in (1, -1):
        for bx in (-20, 20):
            for by in (-20, 20):
                bp = (bx, sy * (BATTERY[1] / 2 + 32) + by, HULL_Z0 + FLOOR)
                post = cyl(3.5, DRIVER_POST_H, bp, (0, 0, 1)).union(
                    cq.Workplane("XY").add(cq.Solid.makeCone(4.0, 3.5, 4, cq.Vector(*bp))))
                body = body.union(post)
                body = body.cut(cyl(PILOT / 2, 12, (bp[0], bp[1], bp[2] + DRIVER_POST_H - 11), (0, 0, 1)))
    # joint at the split: the rear piece carries splice plates (see splice()) that reach into the
    # front piece; every screw goes in from outside, through the front piece into a splice plate
    for sx_, sy_, sz_, d in joint_screws():
        body = body.cut(cyl(1.7, 12, (sx_ - 6 * d[0], sy_ - 6 * d[1], sz_ - 6 * d[2]), d))
    # regulator tray posts (see reg_tray())
    for name in REGS:
        for px, py, h in tray_posts(name):
            bp = (px, py, HULL_Z0 + FLOOR)
            body = body.union(cyl(3.5, h, bp, (0, 0, 1))).union(
                cq.Workplane("XY").add(cq.Solid.makeCone(5.0, 3.5, 4, cq.Vector(*bp))))
            body = body.cut(cyl(PILOT / 2, 8, (px, py, bp[2] + h - 7), (0, 0, 1)))
    # deck lid screws: 45-degree gussets under the top edge (print without supports), notched for the lid's lip
    for gx in DECK_SCREW_X:
        for sy in (1, -1):
            yw = HULL_W / 2 - WALL
            pts = [(sy * yw, HULL_Z1 - 28), (sy * yw, HULL_Z1), (sy * (yw - 16), HULL_Z1), (sy * (yw - 16), HULL_Z1 - 12)]
            g = cq.Workplane("YZ", origin=(gx - 5, 0, 0)).polyline(pts).close().extrude(10)
            g = g.cut(box(12, 5, 6, gx, sy * (yw - 2.5 + 0.5), HULL_Z1 - 5))
            body = body.union(g).cut(cyl(PILOT / 2, 16, (gx, sy * DECK_SCREW_Y, HULL_Z1 - 15), (0, 0, 1)))
    # bumper screws through the end walls, fender screws through the side walls (nuts inside)
    for s in (1, -1):
        for y in BUMP_SCREW_Y:
            body = body.cut(cyl(1.7, 15, (s * (HULL_L / 2 + 5), y, BUMP_Z0 + 23), (-s, 0, 0)))
    # sensor cables from the front bumper into the hull (hidden behind the bumper)
    body = body.cut(box(10, 36, 12, HULL_L / 2, 0, BUMP_Z0 + 28))
    for sx in (1, -1):
        for sy in (1, -1):
            for dx in (-14, 14):
                body = body.cut(cyl(1.7, 15, (sx * WHEELBASE / 2 + dx, sy * (HULL_W / 2 + 5), WHEEL_D + 8 - 14), (0, -sy, 0)))
    # rear face: power switch and fuse above the bumper, charge/XT60 access behind it
    zp = BUMP_Z1 + 3 + SWITCH[1] / 2 + 1
    body = body.cut(box(10, SWITCH[0], SWITCH[1], -HULL_L / 2, SWITCH_Y, zp - SWITCH[1] / 2))
    body = body.cut(box(2 * (WALL - SWITCH_PANEL), SWITCH[0] + 6, SWITCH[1] + 6,
                        -HULL_L / 2 + WALL, SWITCH_Y, zp - SWITCH[1] / 2 - 3))
    body = body.cut(cyl(FUSE_D / 2, 10, (-HULL_L / 2 - 5, FUSE_Y, zp), (1, 0, 0)))
    body = body.cut(box(20, 28, 18, -HULL_L / 2, 0, HULL_Z0 + 23))
    # decorative panel lines on the sides
    for x0 in (-75, 75):
        body = body.cut(box(2, 2, 40, x0, HULL_W / 2, 45)).cut(box(2, 2, 40, x0, -HULL_W / 2, 45))
    return body


SPLICE_L, SPLICE_T = 10.0, 6.0               # how far the splice plates reach into the front piece, thickness
SPLICE_GAP = 0.3                              # clearance between the splice plates and the front piece


def joint_screws():
    """(x, y, z, direction) of the joint screws, entering from outside the front piece."""
    x = SPLIT_X + SPLICE_L / 2
    out = [(x, y, HULL_Z0, (0, 0, 1)) for y in (-75, -45, 45, 75)]            # from below, beside the hatch
    for sy in (1, -1):
        for z in (HULL_Z0 + 20, HULL_Z0 + 50, HULL_Z1 - 22):
            out.append((x, sy * HULL_W / 2, z, (0, -sy, 0)))                     # from the sides
    return out


def splice():
    """Splice plates fixed to the rear piece: a floor plate and one plate inside each side wall.

    They overlap the front piece by SPLICE_L; M3 x 8 screws from below and from the sides
    go through the front piece's floor / walls and bite into them (2.5 mm pilot holes).
    """
    x0, x1 = SPLIT_X - 6, SPLIT_X + SPLICE_L
    zf = HULL_Z0 + FLOOR
    inner = HULL_W / 2 - WALL
    s = None
    for xa, xb, g in ((x0, SPLIT_X, 0.0), (SPLIT_X - 1, x1, SPLICE_GAP)):   # fused to the rear piece, then
        xm = (xa + xb) / 2                                                    # a sliding fit in the front piece
        part = box(xb - xa, 2 * inner - 2 * SPLICE_T - 1, SPLICE_T, xm, 0, zf + g)
        for sy in (1, -1):
            part = part.union(box(xb - xa, SPLICE_T, HULL_Z1 - 6 - zf, xm, sy * (inner - g - SPLICE_T / 2), zf + g))
        s = part if s is None else s.union(part)
    for sx_, sy_, sz_, d in joint_screws():
        s = s.cut(cyl(PILOT / 2, 12, (sx_, sy_, sz_), d))
    return s


def hatch_screws():
    dx = (BATTERY[0] + 4) / 2 + HATCH_RIM / 2
    dy = (BATTERY[1] + 4) / 2 + HATCH_RIM / 2
    return [(BATTERY_X + sx * dx, sy * dy) for sx in (1, -1) for sy in (1, -1)]


def battery_hatch():
    """Floor hatch under the battery: the battery comes out downwards, nothing on top is touched."""
    ox, oy = BATTERY[0] + 4, BATTERY[1] + 4
    h = box(ox + 2 * HATCH_RIM + 6, oy + 2 * HATCH_RIM + 6, HATCH_T, BATTERY_X, 0, HULL_Z0 - HATCH_T)
    h = h.union(box(ox - 0.6, oy - 0.6, FLOOR, BATTERY_X, 0, HULL_Z0))
    for hx, hy in hatch_screws():
        h = h.cut(cyl(1.7, 20, (hx, hy, HULL_Z0 - 10), (0, 0, 1)))
    h = h.cut(box(24, 8, 2, BATTERY_X, -(oy / 2 + HATCH_RIM), HULL_Z0 - HATCH_T - 1))    # finger pull
    sp = ox - 0.6 - BATTERY_FIT[0] - 2.1                     # spacer behind the pack; 2 mm play for the taped pack
    h = h.union(box(sp, oy - 4, 30, BATTERY_X - (ox - 0.6) / 2 + sp / 2, 0, HULL_Z0 + FLOOR))
    return h


def split_x(part, at=SPLIT_X):
    big = 2000
    front = part.intersect(box(big, big, big, at + big / 2, 0, -big / 2))
    rear = part.intersect(box(big, big, big, at - big / 2, 0, -big / 2))
    return front, rear


# ------------------------------------------------------------- deck lid
def deck():
    # plate rests on the side wall tops and on the ledge the chamfered end walls leave
    lx = HULL_L / 2 - TOP_CHAMFER
    d = box(2 * lx, HULL_W, DECK_T, 0, 0, HULL_Z1)
    # locating lip inside the walls (0.4 clearance; the end walls slope inwards at the top)
    ox, oy = lx - WALL * math.sqrt(2) - 0.4, HULL_W / 2 - WALL - 0.4
    d = d.union(box(2 * ox, 2 * oy, 4, 0, 0, HULL_Z1 - 4).cut(box(2 * ox - 6, 2 * oy - 6, 6, 0, 0, HULL_Z1 - 5)))
    # cable pass-throughs, e-stop and vents behind the canopy
    d = d.cut(box(40, 14, 20, 20, 0, HULL_Z1 - 5)).cut(box(8, 24, 20, 17, 44, HULL_Z1 - 5))
    d = d.cut(box(6, 24, 20, *PI_WIRE_HOLE, HULL_Z1 - 5))  # Pi power, up from the XL4016
    d = d.cut(cyl(ESTOP_D / 2, 20, (*ESTOP_POS, HULL_Z1 - 5), (0, 0, 1)))
    d = d.cut(box(36, 36, 8, *ESTOP_POS, HULL_Z1 - 8))            # lip stops short of the e-stop contact block
    for k in range(3, 5):                                        # vents; the rest is the opening under the ESP32
        d = d.cut(box(4, 50, 20, -118 + 7 * k, 40, HULL_Z1 - 5))
    d = d.cut(box(24, 36, 20, *ESP_POS, HULL_Z1 - 5))            # vent, and the ESP32's wires down into the hull
    for x, y in esp32_screws() + resistor_screws():              # M3 bolt + nut under the lid
        d = d.cut(cyl(1.7, 20, (x, y, HULL_Z1 - 5), (0, 0, 1)))
    for x in DECK_SCREW_X:
        for y in (-DECK_SCREW_Y, DECK_SCREW_Y):
            d = d.cut(cyl(1.7, 20, (x, y, HULL_Z1 - 5), (0, 0, 1)))
    r, depth = CAN_TAB_BOSS
    for x in CAN_TAB_X:                                          # cabin tabs: M3 x 12 from above into a boss under the lid
        for sy in (1, -1):
            d = d.union(cyl(r, depth, (x, sy * CAN_TAB_Y, HULL_Z1 - depth), (0, 0, 1)))
            d = d.cut(cyl(PILOT / 2, 20, (x, sy * CAN_TAB_Y, HULL_Z1 - depth + 1), (0, 0, 1)))
    for x, y in holder_screws() + list(PI_SCREWS):             # holders, M3 bolt + nut under the lid
        d = d.cut(cyl(1.7, 20, (x, y, HULL_Z1 - 5), (0, 0, 1)))
    for dx in (-IMU_SCREW_DX, IMU_SCREW_DX):                     # IMU holder, M3 bolt + nut under the lid
        d = d.cut(cyl(1.7, 20, (IMU_POS[0] + dx, IMU_POS[1], HULL_Z1 - 5), (0, 0, 1)))
    return d


# ------------------------------------------------------------- canopy
def canopy():
    z0 = HULL_Z1 + DECK_T
    z1 = z0 + CAN_H
    pts = [(CAN_X0, z0), (CAN_X1, z0), (CAN_X1, z0 + 14), (CAN_X1 - 30, z1), (CAN_X0 + 12, z1), (CAN_X0, z1 - 18)]
    outer = cq.Workplane("XZ").polyline(pts).close().extrude(CAN_W / 2, both=True)
    outer = outer.edges("|X and >Z").chamfer(14)
    ipts = [(CAN_X0 + CAN_WALL, z0 - 1), (CAN_X1 - CAN_WALL, z0 - 1), (CAN_X1 - CAN_WALL, z0 + 13),
            (CAN_X1 - 31.5, z1 - CAN_WALL), (CAN_X0 + 13, z1 - CAN_WALL), (CAN_X0 + CAN_WALL, z1 - 19)]
    inner = cq.Workplane("XZ").polyline(ipts).close().extrude(CAN_W / 2 - CAN_WALL, both=True)
    inner = inner.edges("|X and >Z").chamfer(12.5)
    c = outer.cut(inner)
    # recessed side "windows" and windscreen
    for sy in (1, -1):
        c = c.cut(box(90, 1.2, 22, 0, sy * (CAN_W / 2 - 0.6), z0 + 16))
        c = c.cut(box(35, 1.2, 14, 75, sy * (CAN_W / 2 - 0.6), z0 + 18))
    ws_mid = ((CAN_X1 + CAN_X1 - 30) / 2, (z0 + 14 + z1) / 2)
    ws_ang = math.degrees(math.atan2(z1 - z0 - 14, -30))
    c = c.cut(windscreen(1.3))
    # roof vents, mast and camera mounts
    for k in range(5):                                            # vents over the Raspberry Pi
        c = c.cut(box(30, 4, 10, -75, -16 + 8 * k, z1 - 5))
    c = c.cut(box(20, 26, 12, MAST_X, 0, z1 - 6))                 # mast socket
    c = c.cut(box(4, 20, 10, CAM_PIVOT[0] - 2, 0, z1 - 6))        # camera ribbon down into the cabin
    for x, y in ((-12, 13), (-12, -13), (10, 0)):                  # camera base, M3 + nut inside
        c = c.cut(cyl(1.7, 10, (CAM_PIVOT[0] + x, y, z1 - 6), (0, 0, 1)))
    for dx, dy in MAST_SCREWS:                                     # mast flange, M3 x 8 up from inside
        c = c.cut(cyl(1.7, 10, (MAST_X + dx, dy, z1 - 6), (0, 0, 1)))
    for x in (-75, 75):                                            # roof rack corner legs, M3 x 12 up from inside
        for sy in (1, -1):
            c = c.cut(cyl(1.7, 10, (x, sy * 52, z1 - 6), (0, 0, 1)))
    # tabs outside the walls that screw down to the deck
    for x in CAN_TAB_X:
        for sy in (1, -1):
            c = c.union(box(12, 12.5, 3, x, sy * (CAN_W / 2 + 5.75), z0))
            c = c.cut(cyl(1.7, 10, (x, sy * CAN_TAB_Y, z0 - 1), (0, 0, 1)))
    return c


def windscreen_angle():
    """Slope of the windscreen in the XZ plane, degrees (baski.py turns the pane back by it to print flat)."""
    return math.degrees(math.atan2(CAN_H - 14, -30))


def windscreen(thick):
    z0 = HULL_Z1 + DECK_T
    z1 = z0 + CAN_H
    a = (CAN_X1, z0 + 14)
    b = (CAN_X1 - 30, z1)
    ang = windscreen_angle()
    mid = ((a[0] + b[0]) / 2, (a[1] + b[1]) / 2)
    n = (math.sin(math.radians(ang)), -math.cos(math.radians(ang)))   # outward normal in XZ
    return (cq.Workplane("XY").box(34, 104, thick).rotate((0, 0, 0), (0, 1, 0), -ang)
            .translate((mid[0] + n[0] * (0.5 - thick / 2) * -1, 0, mid[1] - n[1] * (0.5 - thick / 2))))


def windows():
    z0 = HULL_Z1 + DECK_T
    out = {}
    for sy, n in ((1, "sol"), (-1, "sag")):
        out[f"cam_yan_buyuk_{n}"] = box(89, 1.0, 21, 0, sy * (CAN_W / 2 - 0.5), z0 + 16.5)
        out[f"cam_yan_kucuk_{n}"] = box(34, 1.0, 13, 75, sy * (CAN_W / 2 - 0.5), z0 + 18.5)
    return out


def roof_rack():
    z = HULL_Z1 + DECK_T + CAN_H
    parts = []
    for sy in (1, -1):
        parts.append(box(170, 6, 6, 0, sy * 52, z + 8))
        for x in (-75, 0, 75):
            leg = RACK_LEG if x else 6
            parts.append(box(leg, leg, 8, x, sy * 52, z))
    for x in (-75, 5, 40):                   # front crossbar kept behind the camera
        parts.append(box(6, 104, 6, x, 0, z + 8))                # flush with the rails: prints flat, no bridges
    r = parts[0]
    for p in parts[1:]:
        r = r.union(p)
    for x in (-75, 75):                      # corner legs: M3 x 12 up through the roof, rails stay clear on top
        for sy in (1, -1):
            r = r.cut(cyl(PILOT / 2, 12, (x, sy * 52, z - 0.1), (0, 0, 1)))
    return r


def lidar_mast():
    z = HULL_Z1 + DECK_T + CAN_H - 6
    zr = z + 6                                                   # roof top
    m = box(19, 25, MAST_H + 6, MAST_X, 0, z)
    fx, fy, ft = MAST_FLANGE
    m = m.union(box(fx, fy, ft, MAST_X, 0, zr))                  # flange on the roof
    m = m.union(cq.Workplane("XY", origin=(MAST_X, 0, zr + ft)).rect(fx, fy)        # 45 deg into the column:
                .workplane(offset=(fy - 25) / 2).rect(19, 25).loft())                # prints upside down unsupported
    plate = box(LIDAR[0] + 10, LIDAR[1] + 10, LIDAR_PLATE, MAST_X, 0, z + MAST_H + 6)
    # web under the plate's front, behind the front LiDAR screws so a screwdriver reaches them from below
    m = m.union(plate).union(box(8, LIDAR[1] + 10, 18, MAST_X + 12, 0, z + MAST_H - 12))
    for dx in (-LIDAR_HOLES / 2, LIDAR_HOLES / 2):            # max 4 mm into the LiDAR (datasheet)
        for dy in (-LIDAR_HOLES / 2, LIDAR_HOLES / 2):
            m = m.cut(cyl(1.4, LIDAR_PLATE + 6, (MAST_X + dx, dy, z + MAST_H + 4), (0, 0, 1)))
    for dx, dy in MAST_SCREWS:
        m = m.cut(cyl(PILOT / 2, ft + 1, (MAST_X + dx, dy, zr - 0.5), (0, 0, 1)))
    # LiDAR cable: down the passage into the cabin (the plug goes through first), and a groove in the
    # plate's top from the passage to the back of the LiDAR, where the cable leaves its base
    m = m.cut(box(*LIDAR_CABLE, MAST_H + 30, MAST_X, 0, z - 5))
    zt = z + MAST_H + 6 + LIDAR_PLATE
    gl = LIDAR[0] / 2 + 6
    m = m.cut(box(gl, LIDAR_GROOVE[0], LIDAR_GROOVE[1] + 1, MAST_X - gl / 2, 0, zt - LIDAR_GROOVE[1]))
    return m


def bumper(front=True):
    s = 1 if front else -1
    x0 = s * HULL_L / 2
    ye = HULL_W / 2 - BUMP_SIDE_GAP
    pts = [(x0, -ye), (x0 + s * 10, -ye), (x0 + s * BUMP_D * 0.85, -55), (x0 + s * BUMP_D, 0),
           (x0 + s * BUMP_D * 0.85, 55), (x0 + s * 10, ye), (x0, ye)]
    outer = cq.Workplane("XY", origin=(0, 0, BUMP_Z0)).polyline(pts).close().extrude(BUMP_Z1 - BUMP_Z0)
    cavity = cq.Workplane("XY", origin=(0, 0, BUMP_Z0 + 3)).polyline(
        [(x0 - s, -HULL_W / 2 + 4), (x0 + s * 6, -HULL_W / 2 + 4), (x0 + s * (BUMP_D * 0.85 - 4), -52),
         (x0 + s * (BUMP_D - 4), 0), (x0 + s * (BUMP_D * 0.85 - 4), 52), (x0 + s * 6, HULL_W / 2 - 4),
         (x0 - s, HULL_W / 2 - 4)]).close().extrude(BUMP_Z1 - BUMP_Z0 - 6)
    b = outer.cut(cavity)
    if front:
        for a, y in TOF:
            seat, cone, bosses, pilots = tof_seat()
            b = b.union(tof_place(seat, a, y).intersect(outer)).cut(tof_place(cone, a, y))
            b = b.union(tof_place(bosses, a, y)).cut(tof_place(pilots, a, y))
        for sy in (1, -1):
            pod, hollow = tof_pod(sy)
            seat, cone, bosses, pilots = tof_seat()
            b = b.union(pod.cut(cavity)).cut(hollow)              # no shelf inside: the LEDs go in above it
            b = b.union(tof_side_place(seat, sy).intersect(outer.union(pod))).cut(tof_side_place(cone, sy))
            b = b.union(tof_side_place(bosses, sy)).cut(tof_side_place(pilots, sy))
        b = b.cut(box(8, 20, 10, x0 + 10, 0, BUMP_Z0 - 2))                # line sensor cable up into the bumper
    else:
        b = b.cut(box(30, 40, 22, x0 - 10, 0, BUMP_Z0 + 6))           # XT60 / charge access
    for sy in (1, -1):
        for y in LAMP_Y:
            b = b.cut(cyl(LAMP_D / 2, 30, (x0, sy * y, LAMP_Z), (s, 0, 0)))
    if front:
        for y in (-30, 30):                                            # line sensor bracket screws
            b = b.cut(cyl(1.7, 10, (x0 + 11, y, BUMP_Z0 - 2), (0, 0, 1)))
        for x, y in CLIFF_SCREWS:                                      # cliff sensor arms
            for sy in (1, -1):
                b = b.cut(cyl(1.7, 6, (x, sy * y, BUMP_Z0 - 1), (0, 0, 1)))
    for y in BUMP_SCREW_Y:
        b = b.cut(cyl(1.7, 30, (x0 - s * 5, y, BUMP_Z0 + 23), (s, 0, 0)))
        xc = x0 + s * (bump_face(abs(y) + 3.2) - 0.3)              # flat seat for the head on the sloped face
        b = b.cut(cyl(3.2, 10, (xc, y, BUMP_Z0 + 23), (s, 0, 0)))
    return b


def bump_face(y, inner=False):
    """How far the bumper's outer (or inner) face stands in front of the hull end at |y| = 55..91,
    where the face slopes back towards the corner."""
    if inner:
        return BUMP_D * 0.85 - 4 - (abs(y) - 52) * (BUMP_D * 0.85 - 10) / 39
    return BUMP_D * 0.85 - (abs(y) - 55) * (BUMP_D * 0.85 - 10) / 40


def lamps(front=True):
    """5 mm LED stand-ins: flange just off the sloped inner wall, body and dome through the hole."""
    s = 1 if front else -1
    x0 = s * HULL_L / 2
    out = None
    for sy in (1, -1):
        for y in LAMP_Y:
            xi = x0 + s * (bump_face(y, inner=True) - 0.8)           # the flat flange clears the sloped wall
            led = cyl(LAMP_FLANGE[0] / 2, LAMP_FLANGE[1], (xi - s * LAMP_FLANGE[1], sy * y, LAMP_Z), (s, 0, 0))
            led = led.union(cyl(2.5, 5.1, (xi, sy * y, LAMP_Z), (s, 0, 0)))
            led = led.union(cq.Workplane("XY").sphere(2.5).translate((xi + s * 5.1, sy * y, LAMP_Z)))
            out = led if out is None else out.union(led)
    return out


def tof_place(wp, a, y):
    """Moves a shape drawn in the sensor's frame (x = looking direction, z = up, origin at the
    chip face centre) to sensor (a, y). The board is turned over for the right-hand sensor so
    its screw holes always sit on the thick side of the wall."""
    x_face = HULL_L / 2 + BUMP_D - abs(y) * BUMP_D * 0.15 / 55          # bumper face at this y
    t, r = math.radians(TOF_TILT), math.radians(a)
    d = (math.cos(r) * math.cos(t), math.sin(r) * math.cos(t), math.sin(t))
    if a < 0:
        wp = wp.rotate((0, 0, 0), (1, 0, 0), 180)
    wp = wp.rotate((0, 0, 0), (0, 1, 0), -TOF_TILT).rotate((0, 0, 0), (0, 0, 1), a)
    return wp.translate((x_face - TOF_WALL * d[0], y - TOF_WALL * d[1], TOF_Z - TOF_WALL * d[2]))


def tof_side_place(wp, sy):
    """Moves a shape from the sensor's frame to the left (sy = 1) or right corner sensor."""
    a, dx, y, z = TOF_SIDE
    if sy < 0:
        wp = wp.rotate((0, 0, 0), (1, 0, 0), 180)
    wp = wp.rotate((0, 0, 0), (0, 1, 0), -TOF_TILT).rotate((0, 0, 0), (0, 0, 1), sy * a)
    return wp.translate((HULL_L / 2 + dx, sy * y, z))


def tof_pod(sy):
    """Corner sensor housing: the solid added to the bumper, and the hollow behind the sensor that opens
    into the bumper, so the board goes in from the back like the others."""
    a, dx, y, _ = TOF_SIDE
    c, s = math.cos(math.radians(a)), math.sin(math.radians(a))

    def at(u, v):                                       # u = looking direction, v = along the pod's face
        return dx + u * c - v * s, y + u * s + v * c

    def prism(pts, z0, z1):
        return cq.Workplane("XY", origin=(HULL_L / 2, 0, z0)).polyline([(px, sy * py) for px, py in pts]).close() \
            .extrude(z1 - z0)

    y0 = 63.3                                           # leaves the screw head at y = 60 its flat face
    solid = prism([(0, y0), (bump_face(y0), y0), at(TOF_SIDE_WALL, -9.2), at(TOF_SIDE_WALL, 5), (0, 80.7)],
                  BUMP_Z0, POD_Z1)
    hollow = prism([(-1, 60), (bump_face(60, inner=True), 60), at(0, -8), at(0, 6.6), (-1, at(0, 6.6)[1])],
                   BUMP_Z0 + 3, POD_Z1 - POD_ROOF)
    return solid, hollow


def tof_views():
    """What each sensor looks through, from its chip to 200 mm out."""
    view = cq.Workplane("XY").add(cq.Solid.makeCone(1.5, 1.5 + 200 * math.tan(math.radians(TOF_VIEW)), 200,
                                                    cq.Vector(0, 0, 0), cq.Vector(1, 0, 0)))
    views = {n: tof_place(view, a, y) for (a, y), n in zip(TOF, ("sag", "orta", "sol"))}
    views.update(kose_sol=tof_side_place(view, 1), kose_sag=tof_side_place(view, -1))
    return views


def tof_seat():
    """VL53L1X seat in the sensor frame: a thickened wall, a 30 deg cone window in front of the
    chip, two 2 mm bosses (clear the parts on the board) with M2 self-tap pilots. The bosses are
    4 mm across: the resistor beside the lower hole is 2.6 mm from its centre (Pololu irs11a)."""
    seat = cq.Workplane("XY").box(30, 18, 22, centered=(False, True, True))
    cone = cq.Workplane("XY").add(cq.Solid.makeCone(2.8, 2.8 + 14 * math.tan(math.radians(15)), 14,
                                                    cq.Vector(-0.1, 0, 0), cq.Vector(1, 0, 0)))
    bosses = pilots = None
    for w in (-TOF_HOLE_W, TOF_HOLE_W):
        bo = cyl(2.0, 2.05, (-2, TOF_HOLE_V, w), (1, 0, 0))
        pi = cyl(0.8, 5.6, (-2.1, TOF_HOLE_V, w), (1, 0, 0))
        bosses = bo if bosses is None else bosses.union(bo)
        pilots = pi if pilots is None else pilots.union(pi)
    return seat, cone, bosses, pilots


def tof_board():
    """VL53L1X carrier stand-in in the sensor frame, with room for the soldered wires behind it."""
    pcb = cq.Workplane("XY").box(1, 12.7, 17.8, centered=(False, False, True)).translate((-3, -6.9, 0))
    chip = cq.Workplane("XY").box(1.2, 4.9, 2.5, centered=(False, True, True)).translate((-2, 0, 0))
    wires = cq.Workplane("XY").box(6, 2.5, 17.8, centered=(False, False, True)).translate((-9, -6.9, 0))
    return pcb.union(chip).union(wires)


def fender(sx, sy):
    """Angular wheel arch: flat top over the tyre, sloped ends, outer lip, bolted to the hull side."""
    x = sx * WHEELBASE / 2
    y0 = sy * HULL_W / 2
    w = WHEEL_GAP + WHEEL_W + 11
    top = WHEEL_D + 8
    low = AXLE_Z + 18
    run = WHEEL_D / 2 + 14
    flat = 34.0
    outer = [(x - run, low), (x - flat, top), (x + flat, top), (x + run, low)]
    ins = [(x - run + 4.2, low - 0.01), (x - flat + 1.4, top - FENDER_T), (x + flat - 1.4, top - FENDER_T),
           (x + run - 4.2, low - 0.01)]
    a = cq.Workplane("XZ").polyline(outer + [(x + run, low - 0.01)][:0]).close().extrude(-sy * w)
    b = cq.Workplane("XZ").polyline(ins).close().extrude(-sy * (w - FENDER_T))
    f = a.cut(b).translate((0, y0, 0))
    f = f.edges("|Y and >Z").chamfer(2.5)
    f = f.union(box(48, 4, 26, x, y0 + sy * 2, top - 26))             # bracket onto the hull side
    for dx in (-14, 14):
        f = f.cut(cyl(1.7, 20, (x + dx, y0 - sy * 5, top - 14), (0, sy, 0)))
    f = f.cut(cyl(FENDER_MOUTH, 20, (x, y0 + sy * (w - FENDER_T - 1), AXLE_Z), (0, sy, 0)))   # wheel on and off
    if sx > 0:                                                         # clear view for the corner sensor
        f = f.cut(tof_side_place(cq.Workplane("XY").add(cq.Solid.makeCone(
            1.5, 1.5 + 200 * math.tan(math.radians(TOF_FENDER_VIEW)), 200, cq.Vector(0, 0, 0), cq.Vector(1, 0, 0))), sy))
    return f


def line_sensor_bracket():
    """Hangs from the front bumper's floor; holds a QTR-8 style array 8 mm above the ground."""
    x0 = HULL_L / 2 + 4
    b = box(14, 84, 3, x0 + 7, 0, BUMP_Z0 - 3)
    b = b.union(box(3, 84, BUMP_Z0 - 3 - 8, x0 + 12.5, 0, 8)).union(box(14, 84, 3, x0 + 7, 0, 8))  # flush at the back: prints on it
    # QTR-8RC under the plate, sensors forwards and down; M2 screws from below into the plate,
    # wires soldered on the back go up through the slot and the cable hole into the bumper
    xh = x0 + 8 - QTR[1] / 2 + 2.54                                  # header / hole line
    b = b.cut(box(5.4, 65.2, 10, xh, 0, 5))
    for y in (-QTR_HOLE_Y, QTR_HOLE_Y):
        b = b.cut(cyl(0.8, 6, (xh, y, 7), (0, 0, 1)))
    b = b.cut(box(8, 20, 10, HULL_L / 2 + 10, 0, BUMP_Z0 - 5))      # cable hole, matches the bumper floor
    for y in (-30, 30):
        b = b.cut(cyl(1.7, 10, (x0 + 7, y, BUMP_Z0 - 5), (0, 0, 1)))
    return b


def tray_posts(name):
    """Floor posts for a regulator tray: two under each end ear."""
    (lx, ly, _), (cx, cy), h, _ = REGS[name]
    ey = ly / 2 + 1 + TRAY_EAR / 2
    return [(cx + dx, cy + sy * ey, h) for sy in (1, -1) for dx in (-10, 10)]


def reg_tray(name):
    """Printed tray for a regulator: M3 standoffs for the module's own holes (print it after
    measuring them; REGS), ears screwed onto the floor posts with M3 x 8."""
    (lx, ly, _), (cx, cy), h, holes = REGS[name]
    z = HULL_Z0 + FLOOR + h
    t = box(lx + 2, ly + 2 + 2 * TRAY_EAR, TRAY_T, cx, cy, z)
    for px, py, _ in tray_posts(name):
        t = t.cut(cyl(1.7, 10, (px, py, z - 1), (0, 0, 1)))
    for hx, hy in holes:
        pad = 4.5 if name == "xl4016" else 3                     # wide pads: room to drill if the holes differ
        t = t.union(cyl(pad, TRAY_STANDOFF, (cx + hx, cy + hy, z + TRAY_T), (0, 0, 1)))
        t = t.cut(cyl(PILOT / 2, 10, (cx + hx, cy + hy, z + 1), (0, 0, 1)))
    return t


def snap_tongue(px, py, ang, zb, z_base, length):
    """A flexible tongue with a lip that clicks over a board edge. (px, py) is the middle of the
    board edge, ang the direction pointing into the board, zb the board's underside.
    Returns (cut, add): the slot that frees the tongue from the holder, and the tongue itself.
    0.5 clear of the board, lip 1.0 over it. It needs length to bend: the first ones, 9 mm long with 0.3 of
    play, were too stiff to let the board in; from 19 mm it takes a few newtons."""
    cut = box(3.45, length + 1, zb + 6 - z_base - 3, -1.475, 0, z_base + 3)
    tongue = box(1.6, length, zb + 4.0 - z_base - 2.5, -1.3, 0, z_base + 2.5)
    lip = (cq.Workplane("XZ").polyline([(-0.5, zb + 1.8), (1.0, zb + 1.8), (-0.5, zb + 4.0)]).close()
           .extrude(length / 2, both=True))
    move = lambda w: w.rotate((0, 0, 0), (0, 0, 1), ang).translate((px, py, 0))
    return move(cut), move(tongue.union(lip))


def stm32_holder():
    """STM32F4DISCOVERY holder: a ring the board's edges rest on (2.5 mm ledge, clear of the header
    pins), two snap tongues on each long side, corner stops at the ends (USB and jack stay open).
    Windows on all four sides let the wires out; their tops slope at 45 deg, so they print without support."""
    (L, W), (cx, cy) = STM32_BOARD, STM32_POS
    z0 = HULL_Z1 + DECK_T
    zb = z0 + STM32_LIFT
    h = box(L + 6, W + 6, STM32_LIFT, cx, cy, z0).cut(box(L - 5, W - 3, STM32_LIFT + 2, cx, cy, z0 - 1))  # 1.5 ledge at the ends: last pins 2.2 in
    def window(half, top):
        """Outline (across, z) from the 3 mm sill up to 6 mm under the board, with a flat of 2 * top."""
        zt = zb - 6
        return [(-half, z0 + 3), (half, z0 + 3), (half, zt - (half - top)), (top, zt), (-top, zt), (-half, zt - (half - top))]

    for sx in (1, -1):                                                              # the end jumpers reach 0.9 from the board's edge
        h = h.cut(box(9, W - 0.4, STM32_LIFT + 2, cx + sx * (L / 2 - 7.6), cy, z0 + 3))
    long_side = cq.Workplane("YZ").polyline(window(15.5, 7)).close().extrude(L + 20, both=True)
    ends = cq.Workplane("XZ").polyline(window(22, 9)).close().extrude(W + 20, both=True)
    h = h.cut(long_side.translate((cx, cy, 0))).cut(ends.translate((cx, cy, 0)))
    for sx in (1, -1):
        for dy in (-25, 25):
            c, a = snap_tongue(cx + sx * L / 2, cy + dy, 0 if sx < 0 else 180, zb, zb - 22, 12)
            h = h.cut(c).union(a)
    for sy in (1, -1):
        for sx in (1, -1):
            h = h.union(box(8, 2.4, 3.2, cx + sx * (L / 2 - 6), cy + sy * (W / 2 + 1.7), zb))
    for x, y in holder_screws():
        h = h.union(box(8, 8, 3, x, y, z0)).cut(cyl(1.7, 10, (x, y, z0 - 1), (0, 0, 1)))
    return h


def holder_screws():
    """Deck screw positions of the STM32 holder."""
    (sl, sw), (scx, scy) = STM32_BOARD, STM32_POS
    return [(scx + sx * (sl / 2 + 6.5), scy + dy) for sx in (1, -1) for dy in (-25, 25)]


def pi_xy(bx, by):
    """A point of the Pi's own drawing (microSD end left, USB-C edge at the bottom) on the car."""
    return PI_POS[0] - PI[0] / 2 + bx, PI_POS[1] - PI[1] / 2 + by


def pi_box(bx0, bx1, by0, by1, z0, z1):
    (xa, ya), (xb, yb) = pi_xy(bx0, by0), pi_xy(bx1, by1)
    return box(xb - xa, yb - ya, z1 - z0, (xa + xb) / 2, (ya + yb) / 2, z0)


def pi_profile(pts, bx0, bx1):
    """A (by, z) outline drawn out along the board from bx0 to bx1."""
    x0, y0 = pi_xy(bx0, 0)
    return (cq.Workplane("YZ").polyline([(y0 + by, z) for by, z in pts]).close().extrude(bx1 - bx0).translate((x0, 0, 0)))


def pi_holder():
    """Holder for a bare Raspberry Pi 5, in and out by hand. The header edge goes under two fixed hooks, the other
    edge is pressed down onto two pins (they fill the board's M2.5 holes) and one latch clicks over it; pull the
    latch's tab away from the board to take the Pi out. The latch is a wall standing on the bed that bends sideways,
    along its layers, so it survives being used; the ledge behind it stops it before it bends too far."""
    d = HULL_Z1 + DECK_T
    f, zb = d + PI_FLOOR, d + PI_LIFT
    zt = zb + PI[2]
    h = pi_box(0, 80, 47, 59.3, d, f).union(pi_box(0, 80, 0.5, 9, d, f))                # rails under the long edges
    h = h.union(pi_box(5.5, 16.5, -21, 69, d, f))                                      # rear bar, between the rear screws
    h = h.union(box(12, 138, PI_FLOOR, -8, 0, d))                                       # front bar
    for x, y in PI_SCREWS[:2]:
        h = h.union(box(14, 10, PI_FLOOR, x - 2, y, d))
    for bx in (PI_HOLE, PI_HOLE + PI_PITCH[0]):
        x, y = pi_xy(bx, PI_HOLE)                                                      # posts with a pin
        h = h.union(cq.Workplane("XY").add(cq.Solid.makeCone(4.5, 3, PI_LIFT - PI_FLOOR, cq.Vector(x, y, f)))
                    .intersect(pi_box(-5, 80, 0.5, 20, d, zt)))
        h = h.union(cyl(1.2, 0.9, (x, y, zb), (0, 0, 1)))
        h = h.union(cq.Workplane("XY").add(cq.Solid.makeCone(1.2, 0.8, 0.5, cq.Vector(x, y, zb + 0.9))))
        # posts with a hook: its underside climbs 45 deg from just above the board, so it prints without support
        a, b = max(bx - 3, 0.7), bx + 3
        h = h.union(pi_box(a, b, 49.5, 59.3, d, zb))
        h = h.union(pi_profile([(56.3, d), (59.3, d), (59.3, zt + 4.2), (54.4, zt + 4.2), (54.4, zt + 2.1), (56.3, zt + 0.2)], a, b))
    # latch: root on the rail, beam below the plugs, a stub with the lip at its free end
    bt = -0.2 - PI_LATCH_T                                                             # outer face
    h = h.union(pi_box(18, 24, bt, 3, d, zb - 4)).union(pi_box(18, 64.5, bt, -0.2, d, zb - 4))
    lip = PI_LATCH_LIP
    h = h.union(pi_profile([(bt, d), (-0.2, d), (-0.2, zt - 0.1), (lip, zt + 0.5), (lip, zt + 1.1), (-0.2, zt + 4.5),
                            (-0.2, zt + 10), (bt, zt + 10)], 59.5, 64.5))
    h = h.union(pi_box(55, 64.5, bt, -0.2, d, zb))                                      # wider foot under the stub
    h = h.union(pi_box(54, 76, bt - 6.2, bt - 2.8, d, zt + 4))                          # stop behind the latch, up to the tab
    for x, y in PI_SCREWS:
        h = h.cut(cyl(1.7, 10, (x, y, d - 1), (0, 0, 1)))
    # cable tie for the USB-C cable: two slots joined by a groove underneath
    for bx in (6.7, 15.0):
        h = h.cut(pi_box(bx - 1, bx + 1, -10.5, -6.5, d - 1, f + 1))
    return h.cut(pi_box(5.7, 16.0, -10.5, -6.5, d - 1, d + 1.4))


def pi_standin():
    """Raspberry Pi 5: board, connectors, cooler, the plugs on the header, and what hangs under the board."""
    zb = HULL_Z1 + DECK_T + PI_LIFT
    zt = zb + PI[2]
    s = pi_box(0, 85, 0, 56, zb, zt)
    for bx in (PI_HOLE, PI_HOLE + PI_PITCH[0]):
        for by in (PI_HOLE, PI_HOLE + PI_PITCH[1]):
            s = s.cut(cyl(1.35, 5, (*pi_xy(bx, by), zb - 1), (0, 0, 1)))
    for bx0, bx1, by0, by1, z0, z1 in (
            (70, 88, 39.5, 54.5, zt, zt + 16), (70, 88, 21.6, 36.6, zt, zt + 16), (66.7, 88, 2.2, 18.2, zt, zt + 13.6),  # USB, Ethernet
            (6.7, 15.7, -1, 7, zt, zt + 3.2), (22.3, 29.3, -1.5, 7, zt, zt + 3.4), (35.7, 42.7, -1.5, 7, zt, zt + 3.4),   # USB-C, HDMI
            (47.5, 57, 0.8, 17, zt, zt + 4.1),                                                                            # camera
            (7.1, 57.9, 50, 55.1, zt, zt + 22), (7.1, 57.9, 50, 55.1, zb - 2.5, zb),                                     # header with plugs
            (7, 65, 9, 48, zt, zt + PI_COOLER),                                                                           # cooler
            (-2.5, 13, 22, 35, zb - 2, zb)):                                                                              # microSD
        s = s.union(pi_box(bx0, bx1, by0, by1, z0, z1))
    for bx, by in PI_COOLER_PINS:                                # cooler: spring head above, clip below
        s = s.union(cyl(3.3, 13, (*pi_xy(bx, by), zt), (0, 0, 1))).union(cyl(2.0, 4, (*pi_xy(bx, by), zb), (0, 0, -1)))
    return s


def pi_power_plug():
    """USB-C plug with its strain relief; the cable then turns back to the deck opening."""
    z = HULL_Z1 + DECK_T + PI_LIFT + PI[2] + 1.6
    return pi_box(5.2, 17.2, -29, -1, z - 3.5, z + 3.5)


def cliff_arm(sy):
    """Holder for one FC-51 looking down in front of a front wheel. A foot under the bumper's floor (2 x M3), an arm
    outwards below the fender, and a pocket the board stands in, LEDs down, held by one or two cable ties: it can
    be slid up and down. Prints on its front face, no support."""
    w, ln, t = CLIFF_BOARD
    x0, x1, zf = CLIFF_X, CLIFF_FRONT, BUMP_Z0
    foot = [(HULL_L / 2 + 0.5, 60), (x1, 60), (x1, 105), (x0, 105), (HULL_L / 2 + 0.5, 92)]
    a = cq.Workplane("XY", origin=(0, 0, zf - 3)).polyline(foot).close().extrude(3)
    a = a.union(box(x1 - x0, CLIFF_Y - 84, 14, (x0 + x1) / 2, (CLIFF_Y + 84) / 2, zf - 3))       # arm, beside the corner sensor's pod
    a = a.union(box(x1 - x0, w + 14, ln, (x0 + x1) / 2, CLIFF_Y, CLIFF_Z))
    a = a.cut(box(20, w + 0.6, ln + 20, x0 + CLIFF_BACK + 10, CLIFF_Y, CLIFF_Z - 10))           # pocket, open below, above and in front
    for z in (CLIFF_Z + 8, CLIFF_Z + 22):                                                    # cable ties, let into the back
        for dy in (-1, 1):
            a = a.cut(box(20, 1.8, 3.2, x0, CLIFF_Y + dy * (w / 2 + 3.4), z))
        a = a.cut(box(2.4, w + 8.6, 3.2, x0, CLIFF_Y, z))
    for x, y in CLIFF_SCREWS:
        a = a.cut(cyl(1.7, 10, (x, y, zf - 6), (0, 0, 1)))
    return a if sy > 0 else a.mirror("XZ")


def cliff_standin(sy):
    """FC-51: board, parts, the two LEDs pointing down, and the pins with soldered wires at the top."""
    w, ln, t = CLIFF_BOARD
    x = CLIFF_X + CLIFF_BACK
    s = box(t, w, ln, x + t / 2, CLIFF_Y, CLIFF_Z).union(box(CLIFF_PARTS, w - 2, ln, x + t + CLIFF_PARTS / 2, CLIFF_Y, CLIFF_Z))
    for dy in (-3.2, 3.2):
        s = s.union(cyl(2.5, CLIFF_LED, (x + t + 3.5, CLIFF_Y + dy, CLIFF_Z), (0, 0, -1)))
    s = s.union(box(2, 8, 4.5, x + t + 1, CLIFF_Y, CLIFF_Z + ln))
    return s if sy > 0 else s.mirror("XZ")


def stm32_standin():
    """STM32F4DISCOVERY: board, the parts and short pins on top, and the jumper plugs on the pins underneath."""
    (L, W), (cx, cy) = STM32_BOARD, STM32_POS
    zb = HULL_Z1 + DECK_T + STM32_LIFT
    s = box(L, W, 1.6, cx, cy, zb).union(box(L - 8, W - 3, 9, cx, cy, zb + 1.6))
    for sx in (1, -1):
        s = s.union(box(6, 63.5, STM32_PLUG, cx + sx * (L / 2 - 7.6), cy + W / 2 - 33.8 - 30.5, zb - STM32_PLUG))
    return s


def imu_holder():
    """Pocket for the GY-87 on the deck, bolted down with 2 x M3. The open long side takes the
    header; the arrow points forwards (+x) so the board's axes line up with the car."""
    x, y = IMU_POS
    z = HULL_Z1 + DECK_T
    h = box(IMU[0] + 12 + 16, IMU[1] + 8, 2, x, y, z)
    h = h.union(box(IMU[0] + 4.6, IMU[1] + 4.6, 4, x, y, z).cut(box(IMU[0] + 0.6, IMU[1] + 0.6, 4, x, y, z + 2))
                .cut(box(IMU[0] - 4, 4, 4, x, y - IMU[1] / 2 - 1, z + 2)))
    for dx in (-IMU_SCREW_DX, IMU_SCREW_DX):
        h = h.cut(cyl(1.7, 10, (x + dx, y, z - 1), (0, 0, 1)))
    arrow = cq.Workplane("XY").polyline([(x + 5, y), (x - 3, y + 4), (x - 3, y - 4)]).close().extrude(1)
    return h.cut(arrow.translate((0, 0, z + 1.5)))


def esp32_screws():
    (_, ly, _), (cx, cy) = ESP, ESP_POS
    return [(cx, cy + sy * (ly / 2 + ESP_PLAY / 2 + ESP_END + 4)) for sy in (1, -1)]


def esp32_lid_screws():
    (_, ly, _), (cx, cy) = ESP, ESP_POS
    return [(cx + sx * ESP_SCREW_DX, cy + sy * (ly / 2 + ESP_PLAY / 2 + ESP_END / 2)) for sx in (1, -1) for sy in (1, -1)]


def esp32_holder():
    """Two blocks the ends of the board rest in, on a frame bolted to the deck with 2 x M3 (nuts under the
    lid). The long sides stay open for the jumpers; a slot in the left block takes the USB plug."""
    (lx, ly, lt), (cx, cy) = ESP, ESP_POS
    z0 = HULL_Z1 + DECK_T
    px, py = lx + ESP_PLAY, ly + ESP_PLAY
    zb = z0 + ESP_LIFT
    ox = px + 4.8
    h = box(ox, py + 2 * ESP_END, 3, cx, cy, z0).cut(box(ox - 8, py - 2 * ESP_LEDGE, 5, cx, cy, z0 - 1))
    for sy in (1, -1):
        h = h.union(box(ox, ESP_END + ESP_LEDGE, ESP_LIFT + lt, cx, cy + sy * (py / 2 + (ESP_END - ESP_LEDGE) / 2), z0))
    h = h.cut(box(px, py, 10, cx, cy, zb))
    h = h.cut(box(14, ESP_END + 2, 10, cx, cy + py / 2 + ESP_END / 2 + 1, zb - 4))       # USB plug
    for x, y in esp32_lid_screws():
        h = h.cut(cyl(PILOT / 2, 14, (x, y, zb + lt - 13), (0, 0, 1)))
    for x, y in esp32_screws():
        sy = 1 if y > cy else -1
        h = h.union(box(12, 9, 3, x, y - sy * 0.5, z0)).cut(cyl(1.7, 10, (x, y, z0 - 1), (0, 0, 1)))
    return h


def esp32_lid():
    """Cover over the ESP32: 4 x M3 into the blocks; four corner pads keep the board down (0.2 play)."""
    (lx, ly, lt), (cx, cy) = ESP, ESP_POS
    px, py = lx + ESP_PLAY, ly + ESP_PLAY
    zt = HULL_Z1 + DECK_T + ESP_LIFT + lt                         # top of the blocks and of the board
    ox, oy = px + 4.8, py + 2 * ESP_END
    c = box(ox, oy, ESP_LID_T, cx, cy, zt + ESP_LID_GAP)
    for sx in (1, -1):
        c = c.union(box(2, oy, ESP_LID_GAP, cx + sx * (ox / 2 - 1), cy, zt))              # long sides
        for sy in (1, -1):
            x, y = cx + sx * ESP_SCREW_DX, cy + sy * (py / 2 + ESP_END / 2)
            c = c.union(box(7.2, ESP_END, ESP_LID_GAP, cx + sx * (ox / 2 - 3.6), y, zt))  # screw pillars on the blocks
            c = c.union(box(3, 3, ESP_LID_GAP - 0.2, cx + sx * (px / 2 - 1), cy + sy * (py / 2 - 0.5), zt + 0.2))
    c = c.union(box(ox, 2, ESP_LID_GAP, cx, cy - oy / 2 + 1, zt))                         # closed at the antenna end
    for x, y in esp32_lid_screws():
        c = c.cut(cyl(1.7, 20, (x, y, zt - 1), (0, 0, 1)))
    return c


def esp32_standin():
    """Board, radio module and USB socket on top, header pins with jumper plugs underneath."""
    (lx, ly, lt), (cx, cy) = ESP, ESP_POS
    zb = HULL_Z1 + DECK_T + ESP_LIFT
    s = box(lx, ly, lt, cx, cy, zb).union(box(18, 25.5, 3.2, cx, cy - ly / 2 + 12.75, zb + lt))
    s = s.union(box(8, 6, 2.8, cx, cy + ly / 2 - 2.5, zb + lt))
    for sx in (1, -1):
        s = s.union(box(2.6, 38.1, 17, cx + sx * 12.7, cy, zb - 17))
    return s


def resistor_screws():
    return [(RES_POS[0], RES_POS[1] + sy * RES_DY) for sy in (1, -1)]


def resistor_holder():
    """Spacer under the pull-down board: two feet on a thin bar, clear of the solder joints. The same two
    M3 x 12 go through board, spacer and deck (nuts under the lid)."""
    (cx, cy), z0 = RES_POS, HULL_Z1 + DECK_T
    h = box(7, 2 * RES_DY, 1.2, cx, cy, z0)
    for x, y in resistor_screws():
        h = h.union(cyl(3.5, RES_LIFT, (x, y, z0), (0, 0, 1))).cut(cyl(1.7, 10, (x, y, z0 - 1), (0, 0, 1)))
    return h


def resistor_standin():
    z = HULL_Z1 + DECK_T + RES_LIFT
    return box(*RES, *RES_POS, z).union(box(12, 16, 4, *RES_POS, z + RES[2])).union(box(12, 16, 2, *RES_POS, z - 2))


def cam_place(wp, tilt=True):
    """Camera parts are drawn with the pivot at the origin, lens looking along +x."""
    if tilt:
        wp = wp.rotate((5, 0, 0), (5, 1, 0), CAM_TILT)                  # about the pivot screw
    return wp.translate((CAM_PIVOT[0], 0, HULL_Z1 + DECK_T + CAN_H + CAM_PIVOT[1]))


def camera_base():
    """Fork on the roof: base plate (3 x M3 into the roof, nuts inside the cabin), two ears with the
    M3 pivot, a slot behind for the ribbon cable."""
    h = CAM_PIVOT[1]
    b = box(30, 40, 3, -1, 0, -h)
    for sy in (1, -1):
        ear = box(12, CAM_EAR_T, h + 6, 5, sy * (CAM_PLATE_W / 2 + 0.5 + CAM_EAR_T / 2), -h)
        b = b.union(ear)
    b = b.cut(cyl(1.7, 50, (5, -25, 0), (0, 1, 0)))
    b = b.cut(box(4, 20, 10, -2, 0, -h - 1))                          # ribbon cable slot
    for x, y in ((-12, 13), (-12, -13), (10, 0)):
        b = b.cut(cyl(1.7, 10, (x, y, -h - 1), (0, 0, 1)))
    return b


def camera_plate():
    """Tilting plate: the board sits behind it on 4 bosses (M2 x 6 from the back), the lens pokes
    through an open-topped window, the barrel at the bottom takes the M3 pivot."""
    lz = CAM_LENS_Z
    p = box(3, CAM_PLATE_W, lz + 16 + 4.5, 3.5, 0, -4.5)
    p = p.union(cyl(4.5, CAM_PLATE_W, (5, -CAM_PLATE_W / 2, 0), (0, 1, 0)))
    p = p.cut(box(20, 40, 2, 5, 0, -5.3))                            # flat on the barrel to print on
    p = p.cut(box(10, 13, lz + 20, 3.5, 0, lz - 7))                 # window for the lens and sensor
    for y in (-10.5, 10.5):
        for z in (lz, lz + 12.5):
            p = p.union(cyl(2.2, 1.5, (0.5, y, z), (1, 0, 0)))
            p = p.cut(cyl(0.8, 6, (0.4, y, z), (1, 0, 0)))
    return p.cut(cyl(1.7, 40, (5, -20, 0), (0, 1, 0)))


def camera_standin():
    """Camera Module 3, upside down: board behind the plate, lens through it, connector at the bottom."""
    lz = CAM_LENS_Z
    board = box(1.12, 25, 23.862, -0.06, 0, lz - 9.46)
    lens = box(6.98, 10.8, 10.8, 0.5 + 3.49, 0, lz - 5.4)
    conn = box(2.75, 19.6, 5.71, -0.62 - 1.375, 0, lz - 9.46)
    return board.union(lens).union(conn)


# ------------------------------------------------------------- non-printed stand-ins
def wheel_local():
    """Printed wheel, axis along +z, z = 0 at the inner tyre face (towards the hull).

    rim: PETG, bolts to the metal flange coupling with 6 x M3 (same as the current rim)
    tyre: TPU 95A, stretched over the barrel, chevron tread
    ring: PETG bead-lock ring, 6 x M3 into the barrel, clamps the tyre from outside
    """
    w = WHEEL_W
    r_in = TYRE_ID / 2 - RIM_WALL
    # rim: inner flange, barrel, hub plate on the inner side, spoked outer face
    rim = cq.Workplane("XY").circle(RIM_FLANGE / 2).circle(r_in).extrude(3).translate((0, 0, -3))
    rim = rim.union(cq.Workplane("XY").circle(TYRE_ID / 2).circle(r_in).extrude(w))
    rim = rim.union(cq.Workplane("XY").circle(r_in + 0.5).extrude(6).translate((0, 0, -3)))
    face = cq.Workplane("XY").circle(r_in + 0.5).circle(15).extrude(4).translate((0, 0, w - 4))
    # 45 deg cone under the face so it prints hub side down without supports inside the barrel
    face = face.union(cq.Workplane("XZ").polyline([(r_in + 0.5, w - 4 - (r_in + 0.5 - 15)), (r_in + 0.5, w - 4), (15, w - 4)])
                      .close().revolve(360, (0, 0, 0), (0, 1, 0)))
    for k in range(5):
        a = 2 * math.pi * k / 5 + math.pi / 10
        face = face.cut(cq.Workplane("XY").center(23 * math.cos(a), 23 * math.sin(a)).circle(5.5).extrude(30).translate((0, 0, w - 26)))
    rim = rim.union(face)
    for k in range(6):
        a = 2 * math.pi * k / 6
        rim = rim.cut(cq.Workplane("XY").center(HUB_PCD / 2 * math.cos(a), HUB_PCD / 2 * math.sin(a))
                      .circle(HUB_SCREW / 2).extrude(20).translate((0, 0, -10)))
        rim = rim.cut(cq.Workplane("XY").center((r_in + 3) * math.cos(a + 0.5), (r_in + 3) * math.sin(a + 0.5))
                      .circle(1.25).extrude(12).translate((0, 0, w - 11)))
    rim = rim.cut(cq.Workplane("XY").circle(6.5).extrude(20).translate((0, 0, -10)))   # coupling boss
    # bead-lock ring
    ring = cq.Workplane("XY").circle(RIM_FLANGE / 2).circle(r_in).extrude(3).translate((0, 0, w))
    for k in range(6):
        a = 2 * math.pi * k / 6 + 0.5
        ring = ring.cut(cq.Workplane("XY").center((r_in + 3) * math.cos(a), (r_in + 3) * math.sin(a))
                        .circle(1.7).extrude(10).translate((0, 0, w - 2)))
    # tyre with two rows of angled lugs (chevron)
    tyre = cq.Workplane("XY").circle(TYRE_BASE / 2).circle(TYRE_ID / 2).extrude(w)
    n = 18
    for row, (zc, tilt) in enumerate(((w * 0.27, 22), (w * 0.73, -22))):
        for k in range(n):
            a = 360.0 * (k + 0.5 * row) / n
            lug = (cq.Workplane("XY").box(LUG_H + 1, 9, w * 0.42)
                   .rotate((0, 0, 0), (1, 0, 0), tilt)
                   .translate((TYRE_BASE / 2 + (LUG_H - 1) / 2, 0, zc))
                   .rotate((0, 0, 0), (0, 0, 1), a))
            tyre = tyre.union(lug)
    tyre = tyre.intersect(cq.Workplane("XY").circle(WHEEL_D / 2).extrude(w))
    return rim, tyre, ring


def wheel(sx, sy):
    """Places the printed wheel parts at one corner."""
    x = sx * WHEELBASE / 2
    y_in = sy * (HULL_W / 2 + WHEEL_GAP + 3)
    out = []
    for part in wheel_local():
        out.append(part.rotate((0, 0, 0), (1, 0, 0), -90 * sy).translate((x, y_in, AXLE_Z)))
    return out


def motor(sx, sy):
    """Motor body inside the hull, plus the output boss and the 6 mm shaft that come out through the wall."""
    x = sx * WHEELBASE / 2
    face = sy * (HULL_W / 2 - WALL - 6)
    m = cyl(MOTOR_D / 2, MOTOR_L, (x, face, AXLE_Z + MOTOR_SHAFT_OFF), (0, -sy, 0))
    m = m.union(cyl(6, 6, (x, face, AXLE_Z), (0, sy, 0)))
    return m.union(cyl(3, 15.5, (x, face + sy * 6, AXLE_Z), (0, sy, 0)))


def hub(sx, sy):
    """PL-1999 on the shaft, its flange against the rim's inner face."""
    x = sx * WHEELBASE / 2
    rim_face = sy * (HULL_W / 2 + WHEEL_GAP)
    h = cyl(HUB_FLANGE[0] / 2, HUB_FLANGE[1], (x, rim_face, AXLE_Z), (0, -sy, 0))
    h = h.union(cyl(HUB_COLLAR[0] / 2, HUB_COLLAR[1], (x, rim_face - sy * HUB_FLANGE[1], AXLE_Z), (0, -sy, 0)))
    return h.cut(cyl(3, 20, (x, rim_face + sy * 5, AXLE_Z), (0, -sy, 0)))


def driver(y, z):
    """BTS7960 stand-in: heatsink on the floor, the PCB and its parts on top of the posts."""
    sink = box(DRIVER_SINK_W, DRIVER_SINK_W, DRIVER_POST_H, 0, y, z)
    return sink.union(box(DRIVER[0], DRIVER[1], DRIVER[2] - DRIVER_POST_H, 0, y, z + DRIVER_POST_H))


def reg_module(name):
    (lx, ly, lz), (cx, cy), h, _ = REGS[name]
    return box(lx, ly, lz, cx, cy, HULL_Z0 + FLOOR + h + TRAY_T + TRAY_STANDOFF)


def electronics():
    z = HULL_Z0 + FLOOR
    parts = {
        "batarya": box(*BATTERY_FIT, BATTERY_X + (BATTERY[0] + 4) / 2 - 0.3 - BATTERY_FIT[0] / 2, 0, z),
        "batarya_fisi": box(42, 16, 9, BATTERY_X + (BATTERY[0] + 4) / 2 + 24, 0, z + BATTERY_FIT[2] - 25),
        "surucu_sol": driver(BATTERY[1] / 2 + 32, z),
        "surucu_sag": driver(-(BATTERY[1] / 2 + 32), z),
        "regulator": reg_module("lm2596"),
        "pi_regulator": reg_module("xl4016"),
        "anahtar": box(21.7, 21, 15, -HULL_L / 2 + WALL + 21.7 / 2 - 1.5, SWITCH_Y, BUMP_Z1 + 3 + 1 + SWITCH[1] / 2 - 7.5),
        "sigorta_yuvasi": cyl(8, 45, (-HULL_L / 2 + WALL, FUSE_Y, BUMP_Z1 + 4 + SWITCH[1] / 2), (1, 0, 0)),
        "acil_stop": cyl(15, 45, (*ESTOP_POS, HULL_Z1 - 45), (0, 0, 1)).union(
            cyl(20, 30, (*ESTOP_POS, HULL_Z1 + DECK_T), (0, 0, 1))),          # contact block below, mushroom above
        "stm32": stm32_standin(),
        "pi5": pi_standin(), "pi5_fisi": pi_power_plug(),
        "lidar": cyl(LIDAR[0] / 2, LIDAR[2], (MAST_X, 0, HULL_Z1 + DECK_T + CAN_H + MAST_H + LIDAR_PLATE), (0, 0, 1)),
        "kamera": cam_place(camera_standin()),
        "esp32": esp32_standin(), "direnc_karti": resistor_standin(),
        "imu": box(IMU[0], IMU[1], 3, IMU_POS[0], IMU_POS[1], HULL_Z1 + DECK_T + 2),
        "qtr8rc": box(QTR[1], QTR[0], QTR[2] + 1.5, HULL_L / 2 + 12, 0, 8 - QTR[2] - 1.5),
        "lamba_on": lamps(True), "lamba_arka": lamps(False),
    }
    for (a, y), n in zip(TOF, ("sag", "orta", "sol")):
        parts[f"tof_{n}"] = tof_place(tof_board(), a, y)
    parts["zemin_sol"], parts["zemin_sag"] = cliff_standin(1), cliff_standin(-1)
    parts["tof_kose_sol"], parts["tof_kose_sag"] = tof_side_place(tof_board(), 1), tof_side_place(tof_board(), -1)
    return parts


def build():
    os.makedirs(OUT, exist_ok=True)
    for f in os.listdir(OUT):                 # drop parts that no longer exist
        if f.endswith((".stl", ".step")):
            os.remove(os.path.join(OUT, f))
    h_front, h_rear = split_x(hull())
    h_rear = h_rear.union(splice())
    d_front, d_rear = split_x(deck())
    printed = {
        "govde_on": h_front, "govde_arka": h_rear,
        "kapak_on": d_front, "kapak_arka": d_rear,
        "kabin": canopy(), "tavan_rafi": roof_rack(), "lidar_diregi": lidar_mast(),
        "tampon_on": bumper(True), "tampon_arka": bumper(False),
        "camurluk_on_sol": fender(1, 1), "camurluk_on_sag": fender(1, -1),
        "camurluk_arka_sol": fender(-1, 1), "camurluk_arka_sag": fender(-1, -1),
        "cizgi_sensoru_tutucu": line_sensor_bracket(), "kamera_tabani": cam_place(camera_base(), tilt=False),
        "kamera_plakasi": cam_place(camera_plate()),
        "cam_on": windscreen(1.0), "alt_kapak": battery_hatch(), "imu_tutucu": imu_holder(),
        "yuva_stm32": stm32_holder(), "yuva_pi5": pi_holder(),
        "yuva_esp32": esp32_holder(), "esp32_kapagi": esp32_lid(), "direnc_tutucu": resistor_holder(),
        "tabla_lm2596": reg_tray("lm2596"), "tabla_xl4016": reg_tray("xl4016"),
        "zemin_kolu_sol": cliff_arm(1), "zemin_kolu_sag": cliff_arm(-1),
    }
    printed.update(windows())
    other = dict(electronics())
    for sx, n1 in ((1, "on"), (-1, "arka")):
        for sy, n2 in ((1, "sol"), (-1, "sag")):
            rim, tyre, ring = wheel(sx, sy)
            printed[f"jant_{n1}_{n2}"] = rim
            printed[f"lastik_tpu_{n1}_{n2}"] = tyre
            printed[f"kilit_halkasi_{n1}_{n2}"] = ring
            other[f"motor_{n1}_{n2}"] = motor(sx, sy)
            other[f"gobek_{n1}_{n2}"] = hub(sx, sy)

    # nothing inside may overlap: stand-ins and motors against each other and the hull,
    # and every wheel part against the hull, fenders and bumpers
    solids = dict(other)
    solids["govde"] = h_front.union(h_rear)
    solids["kabin"] = printed["kabin"]
    solids["kapak"] = d_front.union(d_rear)
    solids["alt_kapak"] = printed["alt_kapak"]
    for k in ("tampon_on", "tampon_arka", "cizgi_sensoru_tutucu", "zemin_kolu_sol", "zemin_kolu_sag", "imu_tutucu", "tabla_lm2596", "tabla_xl4016",
              "yuva_stm32", "yuva_pi5", "yuva_esp32", "esp32_kapagi", "direnc_tutucu", "kamera_tabani", "kamera_plakasi", "tavan_rafi", "lidar_diregi"):
        solids[k] = printed[k]
    pairs = []
    names = list(solids)
    for i, a in enumerate(names):
        for b in names[i + 1:]:
            if True:
                pairs.append((a, solids[a], b, solids[b]))
    body = {"govde": solids["govde"]}
    body.update({k: v for k, v in printed.items() if k.startswith(("camurluk", "tampon", "zemin_kolu"))})
    body.update({k: v for k, v in other.items() if k.startswith("zemin")})
    for k, v in printed.items():
        if k.startswith(("lastik", "jant", "kilit")):
            for bn, bv in body.items():
                pairs.append((k, v, bn, bv))
    clashes = []
    for a, sa, b, sb in pairs:
        common = sa.intersect(sb)
        v = common.val().Volume() if common.vals() else 0
        if v > 1.0:
            clashes.append((a, b, round(v)))
    for c in clashes:
        print("CAKISMA", c)
    for n, view in tof_views().items():       # a sensor that sees its own vehicle always reports an obstacle
        for part, wp in {**printed, **{k: other[k] for k in ("qtr8rc", "zemin_sol", "zemin_sag")}}.items():
            common = view.intersect(wp)
            v = common.val().Volume() if common.vals() else 0
            if v > 0.5:
                print("GORUS KAPALI", (f"tof_{n}", part, round(v, 1)))

    report = []
    for name, wp in printed.items():
        bb = wp.val().BoundingBox()
        dims = sorted([bb.xlen, bb.ylen, bb.zlen])
        fits = dims[2] <= BED
        report.append((name, bb.xlen, bb.ylen, bb.zlen, fits))
        cq.exporters.export(wp, os.path.join(OUT, f"{name}.step"))
        cq.exporters.export(wp, os.path.join(OUT, f"{name}.stl"), tolerance=0.05, angularTolerance=0.15)
    for name, wp in other.items():
        cq.exporters.export(wp, os.path.join(OUT, f"_{name}.stl"), tolerance=0.1, angularTolerance=0.2)
    with open(os.path.join(OUT, "parcalar.csv"), "w", encoding="utf-8") as f:
        f.write("parca,x_mm,y_mm,z_mm,tablaya_sigar\n")
        for r in report:
            f.write(f"{r[0]},{r[1]:.0f},{r[2]:.0f},{r[3]:.0f},{'evet' if r[4] else 'HAYIR'}\n")
    assembly(printed, other)
    bad = [r[0] for r in report if not r[4]]
    for r in report:
        print(f"{r[0]:24s} {r[1]:6.0f} {r[2]:6.0f} {r[3]:6.0f}  {'ok' if r[4] else 'SIGMIYOR'}")
    if bad:
        raise SystemExit(f"tablaya sigmayan parcalar: {bad}")


COLORS = [  # first matching prefix wins; also used by render.py
    ("govde", "#3B4048"), ("kapak", "#4A5058"), ("alt_kapak", "#3B4048"), ("kabin", "#E6E1D6"), ("cam_", "#2C3640"),
    ("camurluk", "#E07A2E"), ("tampon", "#2B2F35"), ("tavan_rafi", "#22252A"),
    ("lidar_diregi", "#22252A"), ("cizgi", "#22252A"), ("kamera_", "#22252A"),
    ("jant", "#E07A2E"), ("kilit", "#E07A2E"), ("lastik", "#1E1E1E"), ("motor", "#A9AFB6"), ("gobek", "#C9CED3"),
    ("batarya_fisi", "#E8B400"), ("batarya", "#B83A2E"), ("surucu", "#2E6DB4"), ("regulator", "#2E6DB4"),
    ("pi_regulator", "#2E6DB4"), ("stm32", "#2F7D55"),
    ("pi", "#2F7D55"), ("lidar", "#2A2A2A"), ("kamera", "#111111"),
    ("imu_tutucu", "#22252A"), ("imu", "#2E6DB4"), ("tof", "#2F7D55"), ("zemin_kolu", "#22252A"), ("zemin", "#2E6DB4"), ("qtr", "#A0302A"),
    ("lamba", "#F2EEDC"), ("tabla", "#22252A"), ("yuva", "#22252A"), ("esp32_kapagi", "#22252A"), ("direnc_tutucu", "#22252A"),
    ("esp32", "#2F7D55"), ("direnc", "#C9A227"), ("anahtar", "#111111"), ("sigorta", "#111111"), ("acil_stop", "#C8302A"),
]


def color_of(name):
    for prefix, hx in COLORS:
        if name.startswith(prefix):
            return cq.Color(*(int(hx[i:i + 2], 16) / 255 for i in (1, 3, 5)))
    return cq.Color(0.5, 0.5, 0.5)


def assembly(printed, other):
    """One STEP with every part as its own named, coloured component (opens in Fusion 360)."""
    top = cq.Assembly(name="rover")
    basili = cq.Assembly(name="basili_parcalar")
    hazir = cq.Assembly(name="hazir_parcalar")
    for name, wp in printed.items():
        basili.add(wp, name=name, color=color_of(name))
    for name, wp in other.items():
        hazir.add(wp, name=name, color=color_of(name))
    top.add(basili)
    top.add(hazir)
    top.export(os.path.join(OUT, "rover_montaj.step"))


if __name__ == "__main__":
    build()
