# Roadmap

Written down rather than kept as empty directories, so the repository shows
what exists instead of implying capabilities that do not.

## Prototype 01, version A — STM32 controller ✅

Answered: can it move, be driven wirelessly, and power itself under motor load?

Delivered: differential drive over Bluetooth, STM32 PWM motor control, a
hand-built 3S2P pack with BMS, a working 5 V logic rail.

Surfaced four problems, which became the requirements below. See
[`A-STM32/docs/problems-and-solutions.md`](A-STM32/docs/problems-and-solutions.md).

## Prototype 01, version B — FPGA controller ✅

Answered: can the same car be driven by hardware logic instead of firmware?

Delivered: the STM32 replaced by an Efinix Trion T20 FPGA running a Verilog
design — phone control over Wi-Fi, on-vehicle buttons, lamps, a 300 ms link
watchdog, and a fully simulated and mutation-tested design. See
[`B-FPGA/docs/design.md`](B-FPGA/docs/design.md).

## Prototype 02 — a serviceable platform (in design)

Everything later depends on a platform that is electrically quiet and can be
opened without disassembly, so that comes before any new capability.

Being built as the rover in [`C-Rover/`](C-Rover/): a new printed four-wheel
chassis with room for the sensors of the later stages, designed and test
printed, parts being bought.

- Modular chassis — electronics reachable without partial teardown
- Separated power and signal routing; twisted motor pairs; decoupling at the
  drivers; a clean common ground
- A captured schematic instead of point-to-point wiring
- Room and mounting for sensors not yet fitted
- Battery placement chosen for weight distribution

## Prototype 03 — payload modules (planned, on paper only)

Answers: can the rover carry, power and use task modules without its hull
being redesigned? The deliverable is a common payload port on the roof rack
(mount, fused 12 V and 5 V, I²C and USB to the Pi); the first modules are
lights, environmental sensing and two-way audio, in that order. Starts once
prototype 02 has its Pi running. See
[`C-Rover/docs/prototip-03-plani.md`](C-Rover/docs/prototip-03-plani.md)
(in Turkish).

## Later — perception and autonomy

Deliberately vague, because prototype 02 will change the answers.

- **Perception:** camera, IMU, more distance sensing than one HC-SR04
- **Compute:** a Raspberry Pi class board alongside the STM32 for anything
  heavier than motor control
- **Autonomy:** obstacle avoidance first, then mapping

## Not planned

- A steered axle. Differential drive is simpler and turns in place, which
  matters more in tight spaces than top speed.
- Moving motor control onto the radio chip. Splitting radio from real-time
  control is the design, not an accident — whether the real-time side is the
  STM32 or the FPGA.
