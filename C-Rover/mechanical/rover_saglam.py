"""The sturdy version of the rover: the same car as rover.py, with M3 heat-set inserts wherever a screw
would otherwise cut its thread in plastic or need a nut under the deck lid. For the PETG print that
follows the PLA trial; rover.py and its files stay as they are.

    python C-Rover/mechanical/rover_saglam.py   -> saglam/cikti/ (model), saglam/baski/ (print-ready STLs)

Insert: M3, outer diameter 5, length 5 (RhinoLab RHN-500478 "No4"). Try the hole on insert_deneme first.

Left as they were: the bead-lock ring (the barrel wall is 6 mm), the LM2596's standoffs (solder joints next to
them), the M2 sensor screws, and the bumper, fender and camera screws, which have ordinary nuts.
"""
import os

import cadquery as cq

import baski
import rover as r
from rover import box, cyl

HERE = os.path.dirname(os.path.abspath(__file__))
INSERT_D, INSERT_L = 4.4, 5.0                 # !! hole for the insert (try insert_deneme), insert length
SEAT = INSERT_L + 1.0                         # room for the plastic pushed ahead of it
BOSS = 4.5                                    # boss radius: 2.3 mm of plastic around the hole
LID_BOSS = (5.0, 3.5)                         # under the deck lid: radius, depth (the battery is 4 below the lid)

places = {}                                   # where: number of inserts


def seat(p, d, through, depth=SEAT):
    """Hole for an insert pressed in at p along d, then a clear hole for the end of the screw."""
    return cyl(INSERT_D / 2, depth, p, d).union(cyl(1.7, through, p, d))


def fit(part, name, holes, through, depth=SEAT):
    places[name] = len(holes)
    for p, d in holes:
        part = part.cut(seat(p, d, through, depth))
    return part


UP, DOWN = (0, 0, 1), (0, 0, -1)
base = {n: getattr(r, n) for n in ("hull", "splice", "deck", "roof_rack", "lidar_mast", "reg_tray", "esp32_holder")}


def hatch_screws():
    """Beside the battery opening instead of in the corners of its 5 mm rim, where an insert has no room."""
    return [(r.BATTERY_X + sx * 36, sy * (r.BATTERY[1] / 2 + 2 + 4.5)) for sx in (1, -1) for sy in (1, -1)]


def driver_posts():
    return [(bx, sy * (r.BATTERY[1] / 2 + 32) + by) for sy in (1, -1) for bx in (-20, 20) for by in (-20, 20)]


def hull():
    h = base["hull"]()
    zf = r.HULL_Z0 + r.FLOOR
    for x, y in hatch_screws():
        h = h.union(cyl(BOSS, 8, (x, y, zf), UP))
    for x, y in driver_posts():
        h = h.union(cyl(BOSS, r.DRIVER_POST_H, (x, y, zf), UP))
    trays = [(x, y, ph) for n in r.REGS for x, y, ph in r.tray_posts(n)]
    for x, y, ph in trays:
        h = h.union(cyl(BOSS, ph, (x, y, zf), UP))
    # the opening stays clear of the hatch bosses
    h = h.cut(box(r.BATTERY[0] + 4, r.BATTERY[1] + 4, 12, r.BATTERY_X, 0, r.HULL_Z0 - 1))
    h = fit(h, "Batarya kapağı", [((x, y, r.HULL_Z0), UP) for x, y in hatch_screws()], 9.5)
    h = fit(h, "BTS7960 sürücüler", [((x, y, zf + r.DRIVER_POST_H), DOWN) for x, y in driver_posts()], 12)
    h = fit(h, "Regülatör tablaları", [((x, y, zf + ph), DOWN) for x, y, ph in trays], 8)
    return fit(h, "Kapak → gövde", [((x, sy * r.DECK_SCREW_Y, r.HULL_Z1), DOWN) for x in r.DECK_SCREW_X for sy in (1, -1)], 12)


def splice():
    """The inserts go into the outer faces of the splice plates, before the two halves are put together."""
    g = r.WALL + r.SPLICE_GAP                                   # hull's outside to the plate's outer face
    holes = [((x + g * d[0], y + g * d[1], z + g * d[2]), d) for x, y, z, d in r.joint_screws()]
    return fit(base["splice"](), "Gövde birleşimi", holes, 12, depth=r.SPLICE_T - 0.6)


def lid_screws():
    """Everything that stands on the lid: STM32, Pi, IMU and ESP32 holders, pull-down board."""
    imu = [(r.IMU_POS[0] + dx, r.IMU_POS[1]) for dx in (-r.IMU_SCREW_DX, r.IMU_SCREW_DX)]
    return r.holder_screws() + list(r.PI_SCREWS) + imu + r.esp32_screws() + r.resistor_screws()


def deck():
    d = base["deck"]()
    top = r.HULL_Z1 + r.DECK_T
    rad, dep = LID_BOSS
    for x, y in lid_screws():
        d = d.union(cyl(rad, dep + r.DECK_T, (x, y, r.HULL_Z1 - dep), UP))
    d = fit(d, "Kart yuvaları → kapak", [((x, y, top), DOWN) for x, y in lid_screws()], 12)
    return fit(d, "Kabin → kapak", [((x, sy * r.CAN_TAB_Y, top), DOWN) for x in r.CAN_TAB_X for sy in (1, -1)], 11)


def roof_rack():
    z = r.HULL_Z1 + r.DECK_T + r.CAN_H
    return fit(base["roof_rack"](), "Tavan rafı", [((x, sy * 52, z), UP) for x in (-75, 75) for sy in (1, -1)], 11.5)


def lidar_mast():
    z = r.HULL_Z1 + r.DECK_T + r.CAN_H
    return fit(base["lidar_mast"](), "LiDAR direği", [((r.MAST_X + dx, dy, z), UP) for dx, dy in r.MAST_SCREWS], 7)


def reg_tray(name):
    t = base["reg_tray"](name)
    if name != "xl4016":
        return t
    (_, _, _), (cx, cy), h, holes = r.REGS[name]
    z = r.HULL_Z0 + r.FLOOR + h + r.TRAY_T + r.TRAY_STANDOFF
    return fit(t, "XL4016 → tabla", [((cx + x, cy + y, z), DOWN) for x, y in holes], 6.5)


def esp32_holder():
    z = r.HULL_Z1 + r.DECK_T + r.ESP_LIFT + r.ESP[2]
    return fit(base["esp32_holder"](), "ESP32 kapağı", [((x, y, z), DOWN) for x, y in r.esp32_lid_screws()], 13)


def insert_test():
    """A strip with 4.2, 4.4 and 4.6 mm holes (one, two, three dots), as thick around as the real bosses."""
    t = box(36, 9, 8)
    for k, dia in enumerate((4.2, 4.4, 4.6)):
        x = 12 * (k - 1)
        t = t.cut(cyl(dia / 2, SEAT, (x, 0, 8), DOWN)).cut(cyl(1.7, 9, (x, 0, 8.5), DOWN))
        for j in range(k + 1):
            t = t.cut(cyl(0.6, 1, (x - 1.0 * k + 2.0 * j, -5, 4), (0, 1, 0)))
    return t


r.MAST_FLANGE = (29.6, 44.0, 6.0)             # 2.6 mm of plastic outside the inserts; just clear of the roof vents
r.CAN_TAB_BOSS = (5.0, 9.0)
for fn in (hatch_screws, hull, splice, deck, roof_rack, lidar_mast, reg_tray, esp32_holder):
    setattr(r, fn.__name__, fn)


if __name__ == "__main__":
    r.OUT = os.path.join(HERE, "saglam", "cikti")
    r.build()
    baski.SRC, baski.DST = r.OUT, os.path.join(HERE, "saglam", "baski")
    cq.exporters.export(insert_test(), os.path.join(r.OUT, "insert_deneme.step"))
    baski.ORDER = [("00_insert_deneme", ["insert_deneme"])] + baski.ORDER
    baski.main()
    for k, n in places.items():
        print(f"{n:3d}  {k}")
    print(f"{sum(places.values()):3d}  insert M3 x {INSERT_L:g}, dis cap 5")
