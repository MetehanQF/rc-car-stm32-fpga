# C — Rover

Prototype 02: a new, larger vehicle that grows from the RC car in
[`A-STM32/`](../A-STM32/) into an autonomous rover. The STM32 stays as the
real-time controller; a Raspberry Pi 5 is added on top for the camera, the
LiDAR and mapping.

**Current status: design complete, first hull printed and tested, software
written and tested in simulation only.** The test print confirmed the motor
mounts and the battery bay; the hull joint and the driver mounts were
redesigned from what it showed. Parts are being bought; wheels, bumpers and the
upper body are not printed yet. No part of the software has run on the car.

---

## Stages

Autonomy is added one stage at a time, each on a working car.

| Stage | Adds | Sensors | Status |
|---|---|---|---|
| 1 — chassis | four-wheel skid steer, power, emergency stop | — | 🛠 hull test-printed, parts arriving |
| 2 — obstacle avoidance | stops and steers around obstacles ahead | 5 × VL53L1X time-of-flight | 📐 mounts drawn |
| 3 — heading | holds a heading without wheel encoders | GY-87 (MPU6050 + HMC5883L) | 📐 mount drawn |
| 4 — line and lane following | follows a line close up, a lane further ahead | QTR-8RC, Camera Module 3 NoIR | 📐 mounts drawn, camera and Pi on hand |
| 5 — mapping | 2D map and navigation | RPLIDAR C1 | 📐 mast drawn, LiDAR ordered |

What is done and left in each stage: [`../ROADMAP.md`](../ROADMAP.md).

---

## The vehicle

| | |
|---|---|
| Size | 348 × 316 mm with bumpers and fenders, about 265 mm to the top of the LiDAR |
| Drive | 4 × JGB37-520 12 V 66 rpm, skid steer, one BTS7960 per side |
| Wheels | printed: PETG rim, TPU tyre (Ø100 × 40), bead-lock ring, on Pololu 1999 hubs |
| Power | 3S2P 18650 pack with BMS → 10 A fuse → switch; LM2596 5 V for the logic, XL4016 5.1 V for the Pi |
| Controllers | STM32F407 Discovery (motors, sensors, safety), Raspberry Pi 5 in Waveshare Pi5 Module BOX-C boards (camera, LiDAR, mapping) |
| Emergency stop | latching mushroom button in series with both drivers' enable lines: pressing it stops the motors in hardware while the Pi keeps running |
| Controller | printed RC-transmitter style handheld over ESP-NOW: two JH-D202X joysticks, 2.8" TFT telemetry, guarded stop, vibration; the rover stops 300 ms after the link drops ([`docs/kumanda.md`](docs/kumanda.md)) |

The hull is printed in two pieces that fit a 256 mm bed (Bambu Lab P2S). Splice
plates on the rear piece reach into the front piece and every joint screw goes
in from outside. The battery drops in from below through a hatch; the Pi kit
sits in a tray held by a few screws, so the same Pi can go back to its other
job without touching its system.

![Front left](mechanical/gorseller/1_on_sol.png)

---

## Layout

```
mechanical/      parametric CAD (CadQuery) and its outputs
  rover.py         the whole vehicle: every printed part, plus stand-ins for the electronics
  render.py        renders the views in gorseller/
  baski.py         lays each part flat for printing, sorted into print-order folders
  baski/           print-ready STLs in print order, parcalar.csv (sizes, material, weight)
  cikti/           rover_montaj.step: the full assembly, opens in Fusion 360
  gorseller/       rendered views
  jant_v1.step     the rim of prototype 01, kept for its hub pattern
kumanda/         the handheld controller: kumanda.py (parametric CAD, clash and bed checks, renders),
                 baski/ print-ready STLs, gorseller/ views, cikti/kumanda_montaj.step
hardware/        BOM.xlsx and bom.py, which writes it (rover and controller)
software/        the Raspberry Pi's program: mapping, navigation, control panel; and a virtual car to try it on
firmware/stm32/  motor control, command priority, link watchdog, gyro and distance sensors
firmware/esp32/  radio bridge: the phone page, and the receiver for the handheld controller
firmware/controller/  the handheld controller
                 (software and firmware are tested on a PC only, none of it on the car yet)
docs/            requirements, the build checklist, the prototype 03 plan and the controller (in Turkish)
```

## Regenerating

The model is driven by measured values at the top of `rover.py`; values still
to be confirmed are marked `!!`. After a change:

```
python C-Rover/mechanical/rover.py     # builds every part, checks for clashes and bed size
python C-Rover/mechanical/render.py    # views
python C-Rover/mechanical/baski.py     # print-ready STLs
```

Needs Python with `cadquery` and `vtk`. `rover.py` stops with a list if a part
no longer fits the bed, and prints `CAKISMA` for any two parts that overlap.

Print settings used: 3 walls, 15 % gyroid, tree supports where needed. Only
three parts need supports: the rear hull piece (under the floor splice plate),
the bumpers (under the top plate, inside) and the cabin (under its four outer
tabs). The print order is in [`docs/yapilacaklar.md`](docs/yapilacaklar.md).
