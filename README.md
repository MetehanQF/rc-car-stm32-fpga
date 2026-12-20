# RC Car — STM32 and FPGA

A remote-controlled car built from the ground up — mechanics, power, motor
control and radio link — and then built a second time with a different kind
of controller.

**The same vehicle exists in two versions:** one controlled by an STM32
microcontroller, one by an FPGA. Same chassis, motor drivers, battery and
command protocol; only the controller differs. Each version has its own folder
with everything that belongs to it.

**Current status: prototype 01 complete, in both versions.** A working
differential-drive car with a hand-built battery pack. Power, motor control and
communication all work under load, and the problems that surfaced are
documented rather than patched over.

**Now: prototype 02, an autonomous rover** — a new four-wheel vehicle that
keeps the STM32 and adds a Raspberry Pi 5, a camera and a LiDAR. Its design is
finished and the first hull is test-printed; parts are arriving. See
[`C-Rover/`](C-Rover/).

| A — STM32 | B — FPGA | C — Rover |
|---|---|---|
| ![STM32 car](A-STM32/hardware/photos/side.jpg) | ![FPGA car](B-FPGA/hardware/photos/top.jpg) | ![Rover](C-Rover/mechanical/gorseller/1_on_sol.png) |
| built | built | designed, being built |

---

## Two versions

The motion controller has been built twice. Both read the same `x,y\n` lines
at 115200 baud and drive the same pair of BTS7960B drivers.

```
                                ┌─► STM32F407 ───── C, HAL ─────────┐
  remote ─► vehicle ESP32 ─UART─┤                                    ├─► BTS7960B ×2 ─► motors
                                └─► TriPi FPGA ──── Verilog ─────────┘
                                      + buttons, lamps, status LEDs
```

| | A — STM32 | B — FPGA |
|---|---|---|
| Board | STM32F407 Discovery | Kuantek TriPi, Efinix Trion T20Q144 |
| Remote | ESP32 joystick over Bluetooth | phone browser over Wi-Fi |
| Extra | HC-SR04 timing | 6 buttons, 5 lamps, 4 status LEDs |
| Link loss | keeps last command | stops within 300 ms, hazards on |
| Shoot-through guard | opposite channel written to 0 | one direction register, 2 ms dead time |
| Folder | [`A-STM32/`](A-STM32/) | [`B-FPGA/`](B-FPGA/) |

Both versions share the same power stage: a hand-built 3S2P 18650 pack behind
a BMS feeds the motor drivers directly and a 5 V logic rail through an LM2596
([`A-STM32/hardware/`](A-STM32/hardware/)).

---

## Approach

The car is built in prototypes, each answering a specific question, and the
answers are kept — including what went wrong.

| Prototype | Question it answers | Status |
|---|---|---|
| **01 — basic RC car** | Can it move, be controlled wirelessly, and power itself under motor load? | ✅ complete — versions A and B |
| **02 — autonomous rover** | A serviceable chassis, then autonomy in stages: obstacles, heading, lines, mapping | 🛠 stage 1 being built, stages 2–5 drawn — [`C-Rover/`](C-Rover/) |
| **03 — payload modules** | Can it carry, power and use task modules — lights, environmental sensing, two-way audio — through one common port? | 📝 planned on paper — [`prototip-03-plani.md`](C-Rover/docs/prototip-03-plani.md) |

Stage by stage, with what is done and what is left: [`ROADMAP.md`](ROADMAP.md).

---

## Repository layout

```
A-STM32/       version A: STM32 firmware, ESP32 Bluetooth sketches, battery pack, docs
  firmware/      stm32/ (STM32CubeIDE project), esp32/ (controller and vehicle)
  hardware/      bill of materials, battery pack build, photos, printed parts (STEP, STL)
  docs/          architecture, problems and solutions
  prototype/     build record
B-FPGA/        version B: FPGA design, ESP32 Wi-Fi sketch, wiring, docs
  firmware/      fpga/ (Efinity project, RTL, testbenches), esp32/ (vehicle_wifi, usb_bridge)
  hardware/      wiring, pin map, photos, 3D-printed upper deck
  docs/          design notes, state machines, verification
  prototype/     build record
  tools/         drive.py for bench tests
C-Rover/       prototype 02: the autonomous rover
  mechanical/    parametric CAD (CadQuery), print-ready STLs, renders
  kumanda/       the handheld controller: CAD, STLs, renders
  hardware/      bill of materials
  docs/          requirements, build checklist, controller, prototype 03 plan
ROADMAP.md     stage-by-stage plan and status
```

Build and flashing instructions are in each version's README.

---

## License

[MIT](LICENSE) for the code, documentation and designs written for this project.

**This does not cover the vendored STM32 files.** `A-STM32/firmware/stm32/Drivers/`
contains STMicroelectronics HAL and ARM CMSIS sources redistributed under their
own upstream licences, and parts of `A-STM32/firmware/stm32/Core/` are STM32CubeMX
generated code carrying ST copyright headers. Those headers are unmodified and
their terms apply. See [NOTICE](NOTICE).
