"""Handheld controller for the rover, RC-transmitter style: two JH-D202X joysticks, a 2.8" colour
TFT, four toggles, a covered arm switch, a rotary encoder, four metal buttons, a guarded red stop
button, an RGB light bar, two vibration motors, a buzzer and an 18650 cell in each grip.

    python C-Rover/kumanda/kumanda.py            builds, checks for clashes and bed size, exports
    python C-Rover/kumanda/kumanda.py --render   also renders the views in gorseller/

Outputs: cikti/ (every part as STEP and STL, kumanda_montaj.step), baski/ (print-ready STLs,
parcalar.csv), gorseller/ (PNG views).

Axes: x = across (+x = right hand), y = up, z = out of the face towards the user. The face is
z = 0, the body goes back to z = -BODY_T and the grips bulge further back. Sizes in mm. Values
marked !! come from shop listings rather than a drawing; check them on the real part.

Three main printed pieces, each flat on the bed with no supports except inside the grip domes:
the front shell (face down), the back plate (outside down) and the two grips (base down).
"""
import glob
import math
import os
import sys

import cadquery as cq

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "cikti")
PRINT = os.path.join(HERE, "baski")
IMG = os.path.join(HERE, "gorseller")
BED = 250.0                                   # usable bed of the Bambu Lab P2S (256 minus margin)

# ------------------------------------------------------------- body
# outline of the face, right half from the top centre clockwise; mirrored for the left half and
# run through a closed spline, so the body has no straight edges or corners
HALF = [(0, 80), (40, 78), (72, 70), (96, 56), (104, 30), (104, 0), (101, -35), (100, -75), (95, -105),
        (80, -121), (62, -121), (48, -106), (40, -80), (26, -63), (0, -61)]
OUTLINE = HALF + [(-x, y) for x, y in reversed(HALF[1:-1])]
BODY_T, WALL = 44.0, 2.4
PLATE_Z = -BODY_T + WALL                      # front shell rim = back plate inner face
FRONT_CH, BACK_CH = 3.0, 2.0                  # 45 deg chamfers: crisp edges that print without support
LIP = (1.6, 2.8, 1.0)                         # rim lip: from / to (inwards from the outline), height
GROOVE = (1.4, 3.0, 1.2)                      # matching groove in the back plate
SCREWS = [(95, 10), (-95, 10), (48, 60), (-48, 60), (36, -62), (-36, -62)]   # M3 x 12 countersunk, from the back
BOSS_D, PILOT = 7.0, 2.5

# ------------------------------------------------------------- grips (separate printed domes)
GRIP_C = (72.0, -67.0, -BODY_T)               # ellipsoid centre on the plate (right grip; the left is mirrored)
GRIP_R = (30.0, 57.0, 28.0)                   # semi-axes: across, along, depth -> 72 mm deep at the palm
GRIP_SCREWS = ((52.0, -67.0), (92.0, -67.0), (72.0, -20.0))   # M3 x 10 from inside the plate into the dome
GRIP_OPEN = (61.0, 83.0, -114.0, -40.0)       # opening in the plate for the cell: x0, x1, y0, y1
CELL = (18.6, 67.0)                           # 18650 with tabs: diameter, length
CELL_C = (72.0, -77.0, -46.0)                 # cell centre, axis along y
CRADLE = (6.0, 20.0, 0.2)                     # cell saddles in the grip: thickness, distance from the cell's middle, play
CELL_STOP = (3.0, 0.5, -50.0)                 # end stops: thickness, play at the cell's ends, top (below the tabs)

# ------------------------------------------------------------- face layout
# MSP2807 2.8" SPI ILI9341 touch module, from the maker's outline drawing (LCDWIKI MSP2807_Size, V1.0),
# turned landscape with the pin header on the left. Offsets are from the board centre towards the
# end without the header: the glass sits 2.0 off centre, the active area 4.9, so the board is moved
# left by 4.9 to centre the picture on the face.
TFT_PCB = (86.0, 50.0, 1.6)
TFT_GLASS = (69.2, 50.0, 4.0)                 # LCD, tape and touch panel on the board (5.6 total - 1.6 board)
TFT_GLASS_DX, TFT_AA_DX = 2.0, 4.9
TFT_POS = (-TFT_AA_DX, 30.0)                  # board centre
TFT_HOLE_X, TFT_HOLE_Y = (-36.08, 40.0), 22.0 # 4 x 3.2 holes: 76.08 x 44 pattern, 6.92 / 3.0 from the ends
TFT_WIN = (60.0, 45.0)                        # window over the 57.6 x 43.2 active area
# JH-D202X-R2 2-axis joystick: 41 mm panel hole, 49.6 square body, 66 high, +-28 deg, inserted from
# behind; four 2.5 mm screws through a pressure ring on top. How the 66 mm splits above and below
# the panel is not published; measured on the real ones (29.12.2026): 26 below, 41 above, body ~50,
# the round part through the hole ~30. Only the reference meshes (_gimbal_*) depend on these two.
GIMBAL_X, GIMBAL_Y = 67.0, -22.0
GIMBAL_BODY, GIMBAL_DEPTH, GIMBAL_UP = 49.6, 26.0, 41.0   # depth below and height above the face, measured
GIMBAL_HOLE, GIMBAL_OPEN = 32.5, 41.0         # screw square (!! square, not a circle; shop listings), panel hole
BEZEL = 54.0                                  # printed accent frame under each pressure ring
TOGGLES = {"hiz": (-82, 52, "HIZ"), "far": (-82, 30, "FAR"), "mod": (82, 52, "MOD"), "tank": (82, 30, "TANK")}
TOGGLE_D = 6.6                                # MTS-203L / MTS-202L long-bat toggles: 1/4" (6.35) bushing, not M6;
                                              # 6.2 printed too tight for them (31.12.2026)
ARM_POS, ARM_D = (-60.0, 30.0), 12.2          # !! medium toggle (12 mm bushing) under the safety cover
ENC_POS, ENC_D = (60.0, 30.0), 7.2            # EC11 encoder with push, M7 bushing
BUTTON_Y, BUTTON_X = -6.0, (-30.0, -10.0, 10.0, 30.0)
BUTTON_D = 16.2                               # 16 mm metal push buttons
STOP_POS, STOP_D = (0.0, -38.0), 16.2         # 16 mm latching button (or a 16 mm mushroom, head up to 30)
GUARD = (40.0, 32.0, 11.0)                    # stop guard ring: outer, inner diameter, height
BAR_POS, BAR_SLOT = (0.0, 66.0), (76.0, 6.0)  # light bar: 8 x WS2812 8 mm LEDs behind a diffuser
BAR_LED, BAR_PITCH = (8.0, 10.5), 9.5         # !! LED dome diameter, length; spacing on the strip board
LABEL_H = 4.0

# ------------------------------------------------------------- inside
ESP = (25.4, 62.74, 1.6)                      # ESP32-S3-DevKitC-1 N16R8 (Espressif drawing; !! clones vary)
ESP_Y1 = 80.0 - WALL - 1.0                    # USB end of the board, 1 mm off the top wall
PCF8574 = (16.0, 40.0, 12.0)                  # !! I2C input expander modules, two of them
PCF_POS = ((27.0, 52.0), (27.0, 8.0))
ESP_PAD = (18.0, 50.0, 5.0)                   # pad on the plate between the header rows (foam tape)
ESP_USB_Z = PLATE_Z + ESP_PAD[2] + ESP[2] + 1.6
TP4056 = (17.5, 28.0, 1.6)                    # !! USB-C charger with protection
PORT_Z = -9.0                                 # USB-C and power switch height on the bottom edge
# on the flat middle of the bottom edge (x 4..18 within 0.3 mm), clear of the stop button's body; at x 24 the
# edge already curves into the grip and the charger sat crooked (31.12.2026)
POWER_X, USB_X = -16.0, 18.0
PORT_EDGE = -60.8                             # outer face of the bottom edge at the ports
MT3608 = (17.0, 36.0, 6.0)                    # !! 5 V boost
MT3608_POS = (-25.0, 39.0)
BUZZER, BUZZER_POS = (12.0, 9.5), (-25.0, -20.0)
VIB = (7.0, 15.0, 7.0, 4.0)                   # !! mini motor in its rubber sleeve: dia, length, weight dia, length
VIB_POS = (45.0, -62.0, -29.0)                # body start x (right one), y, z of the axis

# ------------------------------------------------------------- helpers


def box(lx, ly, lz, x=0.0, y=0.0, z=0.0):
    return cq.Workplane("XY").box(lx, ly, lz, centered=(True, True, False)).translate((x, y, z))


def cyl(r, h, pnt, d):
    return cq.Workplane("XY").add(cq.Solid.makeCylinder(r, h, cq.Vector(*pnt), cq.Vector(*d)))


def cone(r1, r2, h, pnt, d):
    return cq.Workplane("XY").add(cq.Solid.makeCone(r1, r2, h, cq.Vector(*pnt), cq.Vector(*d)))


def ellipsoid(c, r):
    s = cq.Workplane().sphere(1.0).val()
    return cq.Workplane("XY").add(s.transformGeometry(cq.Matrix([[r[0], 0, 0, c[0]], [0, r[1], 0, c[1]],
                                                                [0, 0, r[2], c[2]]])))


def plan(off, z0, h):
    """The face outline (offset inwards by -off) extruded from z0 by h."""
    w = cq.Workplane("XY", origin=(0, 0, z0)).spline(OUTLINE, periodic=True, includeCurrent=False).close()
    if off:
        w = w.offset2D(-off)
    return w.extrude(h)


def ring(a, b, z0, h):
    return plan(a, z0, h).cut(plan(b, z0 - 1, h + 2))


def label(text, x, y, size=LABEL_H, depth=0.6):
    return cq.Workplane("XY", origin=(x, y, 0)).text(text, size, -depth, combine=False, halign="center",
                                                     valign="center", font="Arial", kind="bold")


def through(x, y, d):
    return cyl(d / 2, WALL + 2, (x, y, 1), (0, 0, -1))


def rect_window(cx, cy, w, h, ch):
    """Rectangular opening through the face with a 45 deg chamfer on the outside."""
    lead = (cq.Workplane("XY", origin=(cx, cy, 0.01)).rect(w + 2 * ch, h + 2 * ch)
            .workplane(offset=-ch).rect(w, h).loft())
    return lead.union(box(w, h, WALL + 2, cx, cy, -WALL - 1))


def round_window(x, y, d, ch):
    return cone(d / 2 + ch, d / 2, ch, (x, y, 0.01), (0, 0, -1)).union(through(x, y, d))


def mirror_x(wp):
    return wp.mirror("YZ")


# ------------------------------------------------------------- front shell


def front_shell():
    outer = plan(0, -BODY_T, BODY_T).faces(">Z").edges().chamfer(FRONT_CH).faces("<Z").edges().chamfer(BACK_CH)
    cavity = plan(WALL, PLATE_Z, -WALL - PLATE_Z).faces(">Z").edges().chamfer(1.6)
    s = outer.intersect(box(300, 300, -PLATE_Z + 1, 0, 0, PLATE_Z)).cut(cavity)
    s = s.union(ring(LIP[0], LIP[1], PLATE_Z - LIP[2], LIP[2]))

    # screw bosses to the back plate
    for x, y in SCREWS:
        s = s.union(cyl(BOSS_D / 2, -PLATE_Z - 1, (x, y, -1), (0, 0, -1)))
        s = s.cut(cyl(PILOT / 2, 14, (x, y, PLATE_Z - 1), (0, 0, 1)))

    # TFT: window over the active area, four standoffs the board rests on (the glass then touches the face)
    tx, ty = TFT_POS
    s = s.cut(rect_window(tx + TFT_AA_DX, ty, *TFT_WIN, 1.5))
    for hx in TFT_HOLE_X:
        for sy in (-1, 1):
            x, y = tx + hx, ty + sy * TFT_HOLE_Y
            s = s.union(cyl(2.3, TFT_GLASS[2] + 0.5, (x, y, -WALL + 0.5), (0, 0, -1)))
            s = s.cut(cyl(1.25, 5, (x, y, -WALL - TFT_GLASS[2] - 0.3), (0, 0, 1)))

    # joysticks: panel hole, four holes for the pressure-ring screws (2.5 mm) into the body
    for sx in (-1, 1):
        gx = sx * GIMBAL_X
        s = s.cut(round_window(gx, GIMBAL_Y, GIMBAL_OPEN, 1.0))
        for dx in (-1, 1):
            for dy in (-1, 1):
                s = s.cut(through(gx + dx * GIMBAL_HOLE / 2, GIMBAL_Y + dy * GIMBAL_HOLE / 2, 2.8))

    # panel parts
    for x, y, text in TOGGLES.values():
        s = s.cut(through(x, y, TOGGLE_D)).cut(label(text, x, y - 10))
    s = s.cut(through(*ARM_POS, ARM_D)).cut(label("OTONOM", ARM_POS[0], ARM_POS[1] - 22))
    s = s.cut(through(*ENC_POS, ENC_D)).cut(label("MENÜ", ENC_POS[0], ENC_POS[1] - 18))
    s = s.cut(through(*STOP_POS, STOP_D))
    s = s.cut(label("C-ROVER", 0, 73.5, 5.0))

    # buttons: 16 mm metal panel buttons, held by their own nuts
    for x in BUTTON_X:
        s = s.cut(through(x, BUTTON_Y, BUTTON_D))

    # light bar: slot for the diffuser, a frame round it that the LED strip board is glued into
    bx, by = BAR_POS
    s = s.cut(box(*BAR_SLOT, WALL + 2, bx, by, -WALL - 1))
    depth = 1.2 + BAR_LED[1] + 1.6 + 0.6                  # diffuser flange, LEDs, strip board
    s = s.union(box(84, 16, depth + 0.5, bx, by, -WALL - depth).cut(box(80.6, 12.6, depth + 2, bx, by, -WALL - depth - 1)))

    # USB slot for programming the ESP32 (top edge, both USB-C sockets) and the bottom ports
    s = s.cut(box(22, 12, 7, 0, 80, ESP_USB_Z - 3.5))
    s = s.cut(box(9.6, 12, 3.8, USB_X, -61, PORT_Z - 1.9))
    s = s.cut(cyl(TOGGLE_D / 2, 14, (POWER_X, -54, PORT_Z), (0, -1, 0)))
    s = s.cut(label("USB", USB_X, -55, 3.2)).cut(label("I/O", POWER_X, -55, 3.2))   # cedillas break the boolean

    # charger: four posts from the face, the board is glued to them with the USB-C at the slot
    c_y0 = PORT_EDGE + WALL + 1.3
    for dx in (-TP4056[0] / 2 + 1.5, TP4056[0] / 2 - 1.5):
        for y in (c_y0 + 2, c_y0 + TP4056[1] - 2):
            s = s.union(box(3, 3, -(PORT_Z - 1.6) - WALL + 0.5, USB_X + dx, y, PORT_Z - 1.6))

    # vibration motor saddles, open to the back
    for sx in (-1, 1):
        for x in (VIB_POS[0] + 4, VIB_POS[0] + VIB[1] - 4):
            sad = box(4, 17, -VIB_POS[2] - WALL + 0.5, sx * x, VIB_POS[1], VIB_POS[2])
            s = s.union(sad.cut(cyl(VIB[0] / 2 + 0.2, 10, (sx * x - 5, VIB_POS[1], VIB_POS[2]), (1, 0, 0))))
    return s


# ------------------------------------------------------------- back plate and grips


def grip_open(sx):
    x0, x1, y0, y1 = GRIP_OPEN
    o = box(x1 - x0, y1 - y0, WALL + 2, sx * (x0 + x1) / 2, (y0 + y1) / 2, -BODY_T - 1)
    return o.edges("|Z").fillet(4)


def back_plate():
    outer = plan(0, -BODY_T, BODY_T).faces(">Z").edges().chamfer(FRONT_CH).faces("<Z").edges().chamfer(BACK_CH)
    p = outer.intersect(box(300, 300, WALL, 0, 0, -BODY_T))
    p = p.cut(ring(GROOVE[0], GROOVE[1], PLATE_Z - GROOVE[2], GROOVE[2] + 1))
    for x, y in SCREWS:                                    # countersunk from the outside
        p = p.cut(cyl(1.7, 10, (x, y, -BODY_T - 1), (0, 0, 1)))
        p = p.cut(cone(3.3, 1.6, 1.7, (x, y, -BODY_T - 0.01), (0, 0, 1)))
    for sx in (-1, 1):
        p = p.cut(grip_open(sx))
        for x, y in GRIP_SCREWS:
            p = p.cut(cyl(1.7, 10, (sx * x, y, -BODY_T - 1), (0, 0, 1)))
    # ESP32 pad, boost converter tray, buzzer cup with sound holes
    ex, ey = 0.0, ESP_Y1 - ESP[1] / 2
    p = p.union(box(*ESP_PAD[:2], ESP_PAD[2] + 0.5, ex, ey, PLATE_Z - 0.5))
    mx, my = MT3608_POS
    p = p.union(box(MT3608[0] + 4, MT3608[1] + 4, 3.5, mx, my, PLATE_Z - 0.5)
                .cut(box(MT3608[0] + 0.6, MT3608[1] + 0.6, 5, mx, my, PLATE_Z)))
    bx, by = BUZZER_POS
    p = p.union(cyl(BUZZER[0] / 2 + 1.6, 6.5, (bx, by, PLATE_Z - 0.5), (0, 0, 1))
                .cut(cyl(BUZZER[0] / 2 + 0.2, 8, (bx, by, PLATE_Z), (0, 0, 1))))
    for dx, dy in ((0, 0), (3.2, 0), (-3.2, 0), (0, 3.2), (0, -3.2)):
        p = p.cut(cyl(0.9, 10, (bx + dx, by + dy, -BODY_T - 1), (0, 0, 1)))
    # name on the back, readable from behind
    plane = cq.Plane(origin=(0, 20, -BODY_T), xDir=(-1, 0, 0), normal=(0, 0, -1))
    p = p.cut(cq.Workplane(plane).text("C-ROVER", 13, -0.8, combine=False, halign="center", valign="center",
                                       font="Arial", kind="bold"))
    return p


def grip(sx):
    c = (sx * GRIP_C[0], GRIP_C[1], GRIP_C[2])
    outer = ellipsoid(c, GRIP_R)
    inner = ellipsoid(c, tuple(r - WALL for r in GRIP_R))
    g = outer.intersect(box(200, 200, 60, c[0], c[1], -BODY_T - 60)).cut(inner)
    for x, y in GRIP_SCREWS:
        b = cyl(BOSS_D / 2, 9, (sx * x, y, -BODY_T), (0, 0, -1)).intersect(outer)
        g = g.union(b).cut(cyl(PILOT / 2, 8, (sx * x, y, -BODY_T + 0.1), (0, 0, -1)))
    # the cell: two saddles hold it from below and the sides, two low stops at its ends keep it from sliding;
    # the wires leave the tabs above the stops, straight up through the opening in the plate
    fill = ellipsoid(c, tuple(r - WALL + 0.6 for r in GRIP_R)).intersect(box(200, 200, 60, c[0], c[1], -BODY_T - 60))
    cx, cy, cz = sx * CELL_C[0], CELL_C[1], CELL_C[2]
    for dy in (-CRADLE[1], CRADLE[1]):
        rib = box(80, CRADLE[0], 40, cx, cy + dy, -BODY_T - 40).intersect(fill)
        g = g.union(rib.cut(cyl(CELL[0] / 2 + CRADLE[2], 20, (cx, cy + dy - 10, cz), (0, 1, 0))))
    for side in (-1, 1):
        y = cy + side * (CELL[1] / 2 + CELL_STOP[1] + CELL_STOP[0] / 2)
        g = g.union(box(80, CELL_STOP[0], 40, cx, y, CELL_STOP[2] - 40).intersect(fill))
    # diagonal grooves where the fingers wrap round
    band = outer.cut(ellipsoid(c, tuple(r - 0.9 for r in GRIP_R))).intersect(box(200, 200, 40, c[0], c[1], -BODY_T - 46))
    grooves = None
    for i in range(-12, 13):
        gv = box(1.4, 140, 45, 0, 0, 0).rotate((0, 0, 0), (0, 0, 1), 30 * sx).translate((c[0] + i * 5.0, c[1], -92))
        grooves = gv if grooves is None else grooves.union(gv)
    return g.cut(band.intersect(grooves))


# ------------------------------------------------------------- small printed parts


def stop_guard():
    x, y = STOP_POS
    wall = cyl(GUARD[0] / 2, GUARD[2], (x, y, 0), (0, 0, 1)).faces(">Z").edges().chamfer(0.6)
    g = cyl(GUARD[0] / 2, 2, (x, y, 0), (0, 0, 1)).union(
        wall.cut(cyl(GUARD[1] / 2, GUARD[2] + 1, (x, y, 2), (0, 0, 1))))
    g = g.cut(cyl(STOP_D / 2, 5, (x, y, -1), (0, 0, 1)))
    for sx in (-1, 1):                                      # notches: the palm still reaches the button
        g = g.cut(box(10, 12, 6, x + sx * GUARD[0] / 2, y, GUARD[2] - 5))
    return g


def gimbal_bezel(sx):
    """Accent frame round each stick, clamped under the joystick's own pressure ring and screws."""
    gx = sx * GIMBAL_X
    b = box(BEZEL, BEZEL, 2.0, gx, GIMBAL_Y, 0).edges("|Z").fillet(8).faces(">Z").edges().chamfer(0.8)
    b = b.cut(round_window(gx, GIMBAL_Y, GIMBAL_OPEN, 1.2).translate((0, 0, 2.0)))
    for dx in (-1, 1):
        for dy in (-1, 1):
            hx, hy = gx + dx * GIMBAL_HOLE / 2, GIMBAL_Y + dy * GIMBAL_HOLE / 2
            b = b.cut(cyl(1.4, 4, (hx, hy, -1), (0, 0, 1)))
    return b


def encoder_knob():
    x, y = ENC_POS
    z0, h, r = 5.0, 14.0, 12.0
    k = cyl(r, h, (x, y, z0), (0, 0, 1)).faces(">Z").edges().chamfer(1.2)
    for i in range(30):                                     # knurl
        a = 360 / 30 * i
        k = k.cut(box(1.2, 2.0, h - 3, r, 0, 0).rotate((0, 0, 0), (0, 0, 1), a).translate((x, y, z0)))
    k = k.cut(box(1.2, 7, 1, x, y + 6, z0 + h - 0.6))     # pointer
    shaft = cyl(3.05, 11, (x, y, z0 - 0.1), (0, 0, 1)).cut(box(4, 8, 12, x + 1.55 + 2, y, z0 - 1))  # D shaft
    return k.cut(shaft)


def diffuser():
    x, y = BAR_POS
    return box(BAR_SLOT[0] - 0.4, BAR_SLOT[1] - 0.4, WALL, x, y, -WALL).union(
        box(80.0, 12.0, 1.2, x, y, -WALL - 1.2))


# ------------------------------------------------------------- bought parts (stand-ins)


def standins():
    p = {}
    tx, ty = TFT_POS
    zg = -WALL - TFT_GLASS[2]
    p["tft"] = (box(*TFT_GLASS[:2], TFT_GLASS[2], tx + TFT_GLASS_DX, ty, zg)
                .union(box(*TFT_PCB[:2], TFT_PCB[2], tx, ty, zg - TFT_PCB[2]))
                .union(box(3, 36, 7.2, tx - TFT_PCB[0] / 2 + 2.0, ty, zg - TFT_PCB[2] - 7.2)))
    for sx, n in ((-1, "sol"), (1, "sag")):
        gx = sx * GIMBAL_X
        g = box(GIMBAL_BODY, GIMBAL_BODY, GIMBAL_DEPTH, gx, GIMBAL_Y, -WALL - GIMBAL_DEPTH)
        g = g.union(cyl(GIMBAL_OPEN / 2 - 0.5, WALL, (gx, GIMBAL_Y, -WALL), (0, 0, 1)))     # boot through the hole
        g = g.union(cyl(22, 3, (gx, GIMBAL_Y, 2.0), (0, 0, 1)))                           # pressure ring
        g = g.union(cyl(16, 7, (gx, GIMBAL_Y, 5.0), (0, 0, 1)))                           # rubber boot
        g = g.union(cyl(5, GIMBAL_UP - 12, (gx, GIMBAL_Y, 12.0), (0, 0, 1)))              # handle
        p[f"gimbal_{n}"] = g
        vx0 = sx * VIB_POS[0]
        p[f"titresim_{n}"] = (cyl(VIB[0] / 2, VIB[1], (vx0, VIB_POS[1], VIB_POS[2]), (sx, 0, 0))
                              .union(cyl(VIB[2] / 2, VIB[3], (vx0 + sx * (VIB[1] + 0.5), VIB_POS[1], VIB_POS[2]), (sx, 0, 0))))
        p[f"pil_{n}"] = cyl(CELL[0] / 2, CELL[1], (sx * CELL_C[0], CELL_C[1] - CELL[1] / 2, CELL_C[2]), (0, 1, 0))
    for k, (x, y, _) in TOGGLES.items():
        p[f"anahtar_{k}"] = (box(13, 13, 10, x, y, -WALL - 10).union(box(10, 10, 6, x, y, -WALL - 16))
                             .union(cyl(3, WALL + 9, (x, y, -WALL), (0, 0, 1))).union(cyl(1.5, 18, (x, y, 9), (0, 0, 1))))
    p["anahtar_guc"] = (box(13, 10, 8, POWER_X, PORT_EDGE + WALL + 6.8, PORT_Z - 4)
                        .union(cyl(3, 12, (POWER_X, PORT_EDGE + WALL, PORT_Z), (0, -1, 0))))
    ax, ay = ARM_POS
    p["arm_anahtari"] = (box(20, 26, 28, ax, ay, -WALL - 28).union(cyl(6, WALL + 2, (ax, ay, -WALL), (0, 0, 1)))
                         .union(box(20, 32, 14, ax, ay, 0.5)))
    exx, eyy = ENC_POS
    p["enkoder"] = (box(12.4, 13.2, 6.5, exx, eyy, -WALL - 6.5).union(box(10, 3, 5, exx, eyy - 4, -WALL - 11.5))
                    .union(cyl(3.5, WALL + 2.5, (exx, eyy, -WALL), (0, 0, 1))).union(cyl(3, 2.4, (exx, eyy, 2.5), (0, 0, 1))))
    sxp, syp = STOP_POS
    p["stop_butonu"] = (cyl(9, 32, (sxp, syp, -WALL), (0, 0, -1)).union(cyl(8, WALL + 4.5, (sxp, syp, -WALL), (0, 0, 1)))
                        .union(cyl(10, 7, (sxp, syp, 4.5), (0, 0, 1))))
    for i, x in enumerate(BUTTON_X):                       # metal buttons: head, thread and body, nut
        p[f"tus_{i + 1}"] = (cyl(9, 2.5, (x, BUTTON_Y, 0), (0, 0, 1)).union(cyl(8, 24, (x, BUTTON_Y, -WALL), (0, 0, -1)))
                             .union(cyl(10, 2.5, (x, BUTTON_Y, -WALL), (0, 0, -1))))
    bx, by = BAR_POS
    z_led = -WALL - 1.2
    leds = box(80, 12, 1.6, bx, by, z_led - BAR_LED[1] - 1.6)            # strip board
    for i in range(8):
        lx = bx + (i - 3.5) * BAR_PITCH
        leds = leds.union(cyl(BAR_LED[0] / 2, BAR_LED[1] - 0.1, (lx, by, z_led - BAR_LED[1]), (0, 0, 1)))
    p["led_cubugu"] = leds
    ey = ESP_Y1 - ESP[1] / 2
    ez = PLATE_Z + ESP_PAD[2]
    p["esp32"] = (box(*ESP, 0, ey, ez).union(box(18, 25.5, 3.2, 0, ey - 15, ez + ESP[2]))
                  .union(box(9, 7.4, 3.2, 0, ESP_Y1 - 2.7, ez + ESP[2])))
    c_y0 = PORT_EDGE + WALL + 1.3
    p["sarj_karti"] = (box(TP4056[0], TP4056[1], TP4056[2], USB_X, c_y0 + TP4056[1] / 2, PORT_Z - 1.6 - TP4056[2])
                       .union(box(9, 7.4, 3.2, USB_X, c_y0 + 3.7 - 1.0, PORT_Z - 1.6)))
    p["yukseltici"] = box(*MT3608, *MT3608_POS, PLATE_Z + 0.2)
    p["buzzer"] = cyl(BUZZER[0] / 2, BUZZER[1], (*BUZZER_POS, PLATE_Z + 0.2), (0, 0, 1))
    for i, (x, y) in enumerate(PCF_POS):
        p[f"pcf8574_{i + 1}"] = box(*PCF8574, x, y, PLATE_Z + 0.2)
    return p


# ------------------------------------------------------------- build


def build():
    for d in (OUT,):
        os.makedirs(d, exist_ok=True)
        for f in os.listdir(d):
            if f.endswith((".stl", ".step")):
                os.remove(os.path.join(d, f))
    printed = {
        "on_kabuk": front_shell(), "arka_kapak": back_plate(),
        "tutamak_sol": grip(-1), "tutamak_sag": grip(1),
        "stop_koruma": stop_guard(), "enkoder_dugmesi": encoder_knob(), "isik_difuzoru": diffuser(),
        "gimbal_cercevesi_sol": gimbal_bezel(-1), "gimbal_cercevesi_sag": gimbal_bezel(1),
    }
    other = standins()

    solids = dict(printed)
    solids.update(other)
    names = list(solids)
    clashes = []
    for i, a in enumerate(names):
        ba = solids[a].val().BoundingBox()
        for b in names[i + 1:]:
            bb = solids[b].val().BoundingBox()
            if ba.xmax < bb.xmin or bb.xmax < ba.xmin or ba.ymax < bb.ymin or bb.ymax < ba.ymin \
                    or ba.zmax < bb.zmin or bb.zmax < ba.zmin:
                continue
            common = solids[a].val().intersect(solids[b].val())
            v = sum(s.Volume() for s in common.Solids())     # faces that only touch carry no volume
            if v > 1.0:
                clashes.append((a, b, round(v)))
    for c in clashes:
        print("CAKISMA", c)
    for name, wp in printed.items():
        if not wp.val().isValid():
            print("GECERSIZ", name)

    report = []
    for name, wp in printed.items():
        bb = wp.val().BoundingBox()
        fits = max(bb.xlen, bb.ylen, bb.zlen) <= BED
        report.append((name, bb.xlen, bb.ylen, bb.zlen, fits))
        cq.exporters.export(wp, os.path.join(OUT, f"{name}.step"))
        cq.exporters.export(wp, os.path.join(OUT, f"{name}.stl"), tolerance=0.05, angularTolerance=0.15)
    for name, wp in other.items():
        cq.exporters.export(wp, os.path.join(OUT, f"_{name}.stl"), tolerance=0.1, angularTolerance=0.2)
    assembly(printed, other)
    for r in report:
        print(f"{r[0]:18s} {r[1]:6.0f} {r[2]:6.0f} {r[3]:6.0f}  {'ok' if r[4] else 'SIGMIYOR'}")
    bad = [r[0] for r in report if not r[4]]
    if bad:
        raise SystemExit(f"tablaya sigmayan parcalar: {bad}")
    export_print(printed)
    return printed, other


COLORS = [  # first matching prefix wins; also used for the renders
    ("on_kabuk", "#2B2F35"), ("arka_kapak", "#3B4048"), ("tutamak", "#E07A2E"), ("stop_koruma", "#E07A2E"),
    ("gimbal_cercevesi", "#E07A2E"),
    ("enkoder_dugmesi", "#C9CED3"), ("tus_", "#C9CED3"), ("isik", "#F2EEDC"), ("pcf", "#2F7D55"),
    ("tft", "#111A22"), ("gimbal", "#A9AFB6"), ("titresim", "#C9CED3"), ("pil", "#2E6DB4"),
    ("anahtar", "#C9CED3"), ("arm", "#C8302A"), ("enkoder", "#A9AFB6"), ("stop_butonu", "#C8302A"),
    ("led", "#F2EEDC"), ("esp32", "#2F7D55"), ("sarj", "#2E6DB4"),
    ("yukseltici", "#2E6DB4"), ("buzzer", "#111111"),
]


def color_hex(name):
    for prefix, hx in COLORS:
        if name.startswith(prefix):
            return hx
    return "#888888"


def assembly(printed, other):
    top = cq.Assembly(name="kumanda")
    for group, parts in (("basili_parcalar", printed), ("hazir_parcalar", other)):
        a = cq.Assembly(name=group)
        for name, wp in parts.items():
            hx = color_hex(name)
            a.add(wp, name=name, color=cq.Color(*(int(hx[i:i + 2], 16) / 255 for i in (1, 3, 5))))
        top.add(a)
    top.export(os.path.join(OUT, "kumanda_montaj.step"))


# ------------------------------------------------------------- print files

PRINT_ORDER = [
    ("01_on_kabuk", ["on_kabuk"]),
    ("02_arka_kapak", ["arka_kapak"]),
    ("03_tutamaklar", ["tutamak_sol", "tutamak_sag"]),
    ("04_kucuk_parcalar", ["stop_koruma", "gimbal_cercevesi_sol", "gimbal_cercevesi_sag", "enkoder_dugmesi",
                           "isik_difuzoru"]),
]
MATERIAL = {"isik": "PETG (dogal / seffaf)"}


def orient(name, wp):
    """Turns a part the way it sits on the bed: the face, the outside of the plate, the grip base,
    the cap tops and the knob top go down."""
    if name == "on_kabuk" or name.startswith("enkoder"):          # the diffuser stays as is: its flange goes down
        wp = wp.rotate((0, 0, 0), (1, 0, 0), 180)
    elif name.startswith("tutamak"):
        wp = wp.rotate((0, 0, 0), (1, 0, 0), 180)
    bb = wp.val().BoundingBox()
    z0 = min(v.z for v in wp.val().tessellate(0.03, 0.1)[0])       # the box around the splines is up to 0.2 too deep
    return wp.translate((-(bb.xmin + bb.xmax) / 2, -(bb.ymin + bb.ymax) / 2, -z0))


def export_print(printed):
    for old in glob.glob(os.path.join(PRINT, "*", "*.stl")):       # only our own output: Bambu projects (.3mf) stay
        os.remove(old)
    rows = []
    for folder, names in PRINT_ORDER:
        os.makedirs(os.path.join(PRINT, folder), exist_ok=True)
        for name in names:
            wp = orient(name, printed[name])
            cq.exporters.export(wp, os.path.join(PRINT, folder, f"{name}.stl"), tolerance=0.03, angularTolerance=0.1)
            bb = wp.val().BoundingBox()
            mat = next((m for p, m in MATERIAL.items() if name.startswith(p)), "PETG")
            grams = wp.val().Volume() / 1000 * 1.27
            rows.append((folder, name, mat, bb.xlen, bb.ylen, bb.zlen, grams))
            print(f"{folder:18s} {name:18s} {mat:22s} {bb.xlen:5.0f} x {bb.ylen:5.0f} x {bb.zlen:4.0f}  ~{grams:4.0f} g")
    with open(os.path.join(PRINT, "parcalar.csv"), "w", encoding="utf-8") as f:
        f.write("sira,parca,malzeme,x_mm,y_mm,z_mm,dolu_agirlik_g\n")
        for r in rows:
            f.write(f"{r[0]},{r[1]},{r[2]},{r[3]:.0f},{r[4]:.0f},{r[5]:.0f},{r[6]:.0f}\n")


# ------------------------------------------------------------- renders

EXPLODE = {
    "arka_kapak": (0, 0, -70), "tutamak": (0, 0, -120), "_pil": (0, 0, -95), "_esp32": (0, 0, -70),
    "_yukseltici": (0, 0, -70), "_buzzer": (0, 0, -70), "stop_koruma": (0, 0, 30), "enkoder_dugmesi": (0, 0, 30),
    "_tus": (0, 0, 20), "isik": (0, 0, 20), "_pcf": (0, 0, -70),
    "gimbal_cercevesi": (0, 0, 25), "_gimbal": (0, 0, -25),
}


def render_all():
    import vtk

    def rgb(h):
        h = h.lstrip("#")
        return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))

    def actors(skip=(), keep=None, explode=False):
        out = []
        for path in sorted(glob.glob(os.path.join(OUT, "*.stl"))):
            name = os.path.splitext(os.path.basename(path))[0]
            if any(name.startswith(s) for s in skip) or (keep and not name.startswith(keep)):
                continue
            r = vtk.vtkSTLReader()
            r.SetFileName(path)
            n = vtk.vtkPolyDataNormals()
            n.SetInputConnection(r.GetOutputPort())
            n.SetFeatureAngle(35)
            n.SplittingOn()
            m = vtk.vtkPolyDataMapper()
            m.SetInputConnection(n.GetOutputPort())
            a = vtk.vtkActor()
            a.SetMapper(m)
            pr = a.GetProperty()
            pr.SetColor(*rgb(color_hex(name.lstrip("_"))))
            pr.SetSpecular(0.3)
            pr.SetSpecularPower(30)
            pr.SetDiffuse(0.85)
            pr.SetAmbient(0.18)
            if explode:
                for key, off in EXPLODE.items():
                    if name.startswith(key):
                        a.SetPosition(*off)
                        break
            out.append(a)
        return out

    def render(name, acts, pos, focal=(0, -20, -20), up=(0, 1, 0), size=(1600, 1100), zoom=1.0):
        ren = vtk.vtkRenderer()
        ren.SetBackground(0.965, 0.965, 0.955)
        for a in acts:
            ren.AddActor(a)
        kit = vtk.vtkLightKit()
        kit.SetKeyLightIntensity(0.85)
        kit.AddLightsToRenderer(ren)
        cam = ren.GetActiveCamera()
        cam.SetPosition(*pos)
        cam.SetFocalPoint(*focal)
        cam.SetViewUp(*up)
        ren.ResetCamera()
        cam.Zoom(zoom)
        ren.ResetCameraClippingRange()
        win = vtk.vtkRenderWindow()
        win.SetOffScreenRendering(1)
        win.SetMultiSamples(8)
        win.AddRenderer(ren)
        win.SetSize(*size)
        win.Render()
        grab = vtk.vtkWindowToImageFilter()
        grab.SetInput(win)
        grab.Update()
        w = vtk.vtkPNGWriter()
        w.SetFileName(os.path.join(IMG, f"{name}.png"))
        w.SetInputConnection(grab.GetOutputPort())
        w.Write()
        print("yazildi", name)

    os.makedirs(IMG, exist_ok=True)
    inside = ("on_kabuk", "arka_kapak", "tutamak")
    render("1_on", actors(), (-260, 140, 700), zoom=1.3)
    render("2_on_yakin", actors(), (180, 60, 420), focal=(10, 10, 0), zoom=1.9)
    render("3_arka", actors(), (380, 160, -620), focal=(0, -30, -40), zoom=1.3)
    render("4_yandan", actors(), (700, -20, -25), focal=(0, -20, -25), zoom=1.4)
    render("5_patlatilmis", actors(explode=True), (-650, 300, 700), focal=(0, -20, -40), zoom=1.15)
    render("6_ic_on_kabuk", actors(skip=("arka_kapak", "tutamak", "_pil", "_esp32", "_yukseltici", "_buzzer", "_pcf")),
           (120, 160, -600), focal=(0, -10, -20), zoom=1.35)
    render("7_ic_arka_kapak", actors(keep=("arka_kapak", "tutamak", "_pil", "_esp32", "_yukseltici", "_buzzer", "_pcf")),
           (-150, 200, 600), focal=(0, -20, -45), zoom=1.35)
    render("8_ustten", actors(), (0, 700, -10), focal=(0, 0, -20), up=(0, 0, 1), zoom=1.3)


if __name__ == "__main__":
    build()
    if "--render" in sys.argv:
        render_all()
