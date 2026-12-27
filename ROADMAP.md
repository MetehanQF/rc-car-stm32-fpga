# Roadmap

Written down rather than kept as empty directories, so the repository shows
what exists instead of implying capabilities that do not. Status as of
26 December 2026.

| | Step | Status |
|---|---|---|
| 01 A | STM32 car | ✅ done |
| 01 B | FPGA car | ✅ done |
| 02 · 1 | Rover chassis: hull, power, emergency stop | 🛠 designed, hull test-printed, parts arriving |
| 02 · 2 | Obstacle avoidance | 📐 mounts drawn, sensors in the basket, software simulated |
| 02 · 3 | Heading | 📐 mount drawn, IMU in the basket, software simulated |
| 02 · 4 | Line and lane following | 📐 mounts drawn, camera and Pi on hand, line sensor in the basket, software simulated |
| 02 · 5 | Mapping | 📐 mast drawn, LiDAR ordered, software simulated |
| 02 · K | Handheld controller | 📐 designed, firmware simulated, nothing bought or printed |
| 03 | Payload modules | 📝 plan on paper only |

✅ done · 🛠 being built · 📐 designed, not built · 📝 written down only

## Prototype 01, version A — STM32 controller ✅

Answered: can it move, be driven wirelessly, and power itself under motor load?

Delivered: differential drive over Bluetooth, STM32 PWM motor control, a
hand-built 3S2P pack with BMS, a working 5 V logic rail, a two-deck printed
chassis. See [`A-STM32/`](A-STM32/).

Surfaced four problems, which became the requirements for prototype 02. See
[`A-STM32/docs/problems-and-solutions.md`](A-STM32/docs/problems-and-solutions.md).

## Prototype 01, version B — FPGA controller ✅

Answered: can the same car be driven by hardware logic instead of firmware?

Delivered: the STM32 replaced by an Efinix Trion T20 FPGA running a Verilog
design — phone control over Wi-Fi, on-vehicle buttons, lamps, a 300 ms link
watchdog, and a fully simulated and mutation-tested design. See
[`B-FPGA/docs/design.md`](B-FPGA/docs/design.md).

## Prototype 02 — the autonomous rover

A new four-wheel vehicle in [`C-Rover/`](C-Rover/). The STM32 stays as the
real-time controller; a Raspberry Pi 5 is added for the camera, the LiDAR and
mapping. Autonomy is added one stage at a time, each on a working car. Every
stage's sensors already have their mounts in the CAD, so no stage needs the
hull redesigned.

### Stage 1 — chassis 🛠

Four-wheel skid steer, power, emergency stop. Answers prototype 01's problems:
a hull that opens without teardown, motors and drivers below and logic above,
the battery low between the wheels, a 10 A fuse and main switch, and an
emergency stop that cuts both drivers in hardware.

- [x] Design finished and reviewed: no clashes, every screw hole aligned,
  centre of mass in the middle
- [x] First hull test-printed; the hull joint and the driver mounts were
  redesigned from what it showed
- [ ] Two more motors, the second hub pair, fuse holder, fuse and emergency
  stop (ordered or in the basket)
- [ ] Print the second hull, wheels, bumpers, fenders, lid and cabin
- [ ] STM32 firmware for the rover: a 300 ms link watchdog and command
  priority. Version A kept the last command when the link dropped; that has
  to change before the rover is first driven. Written and tested on a PC and in
  QEMU ([`C-Rover/firmware/stm32`](C-Rover/firmware/stm32/)), not yet on the board
- [ ] ESP32 bridge and phone page for the new firmware. Written and tested on a
  PC against the STM32 logic and in a browser
  ([`C-Rover/firmware/esp32`](C-Rover/firmware/esp32/)), not yet on the board
- [ ] Wire it, then measure the motor torque against what turning in place needs

### Stage 2 — obstacle avoidance 📐

Stops and steers around obstacles ahead with 5 × VL53L1X time-of-flight
sensors in the front bumper (−45°, −30°, 0°, 30°, 45°).

- [x] Sensor slots in the bumper, cable path into the hull
- [ ] Sensors (three in the basket, two more needed). Reading them on the STM32 and stopping in assisted mode is
  written and tested on a PC with model sensors, not yet with real ones

### Stage 3 — heading 📐

Holds a heading without wheel encoders, with a GY-87 (MPU6050 + HMC5883L)
on the lid.

- [x] IMU holder
- [ ] IMU (in the basket). The STM32 reads its gyro and passes it on; the Pi holds the heading while it drives.
  Tested in simulation only
- [ ] Encoder motors (JGB37 60 rpm) once in stock, for odometry

### Stage 4 — line and lane following 📐

Follows a line close up with a QTR-8RC under the front bumper, and a lane
further ahead with a Camera Module 3 NoIR on the Raspberry Pi 5.

- [x] Line sensor holder, tilting camera mount, Pi tray, regulator trays
- [x] Pi 5 and camera on hand
- [ ] QTR-8RC and the XL4016 Pi supply (in the basket)
- [ ] Line and lane following: written and driven in simulation, not yet on the car. The STM32 reads the line sensor,
  the Pi steers by it or by the camera, so the rules for who may drive stay in one place

### Stage 5 — mapping 📐

A 2D map and navigation with an RPLIDAR C1 on a mast above the cabin.

- [x] LiDAR mast and roof rack
- [ ] LiDAR (ordered)
- [ ] Mapping, navigation and a web control panel on the Pi: written ([`C-Rover/software`](C-Rover/software/)) and
  tested with a virtual car that runs the STM32's real program, not yet on the car

### Handheld controller 📐

An RC-transmitter style handheld over ESP-NOW: two industrial joysticks, a
2.8" telemetry screen, a guarded stop button, vibration. The rover stops 300 ms
after the link drops. See [`C-Rover/docs/kumanda.md`](C-Rover/docs/kumanda.md)
(in Turkish).

- [x] Parametric CAD, print-ready parts, BOM
- [ ] Parts, print
- [ ] Firmware: written ([`C-Rover/firmware/controller`](C-Rover/firmware/controller/)) and tested on a PC together
  with the bridge and the STM32's program, not yet on a board

The full build checklist, in print order: [`C-Rover/docs/yapilacaklar.md`](C-Rover/docs/yapilacaklar.md)
(in Turkish).

## Prototype 03 — payload modules 📝

Answers: can the rover carry, power and use task modules without its hull
being redesigned? The deliverable is a common payload port on the roof rack
(mount, fused 12 V and 5 V, I²C and USB to the Pi); the first modules are
lights, environmental sensing and two-way audio, in that order. Starts once
prototype 02 has its Pi running; the lamp holes are already in the bumpers. See
[`C-Rover/docs/prototip-03-plani.md`](C-Rover/docs/prototip-03-plani.md)
(in Turkish).

## Not planned

- A steered axle. Skid steer is simpler and turns in place, which matters more
  in tight spaces than top speed.
- Moving motor control onto the radio chip. Splitting radio from real-time
  control is the design, not an accident — whether the real-time side is the
  STM32 or the FPGA.
