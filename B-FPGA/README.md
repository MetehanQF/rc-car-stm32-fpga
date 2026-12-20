# B — FPGA version

The same vehicle with its STM32 replaced by an FPGA: a **Kuantek TriPi** board
carrying an **Efinix Trion T20Q144**, designed in Verilog-2001 and built with
Efinity 2024.1. Developed as the EEE401 HDL course project.

Motors, BTS7960B drivers, battery, LM2596 rail and the `x,y
` UART command
protocol are unchanged from version A. What changed:

- **Remote:** a phone browser over Wi-Fi. The vehicle ESP32 opens an access
  point, serves the joystick page and forwards the same command lines
- **On-vehicle buttons:** four directions, speed level, horn; they override the phone
- **Lamps:** turn signals, hazards, brake, reverse, headlight; 4 status LEDs
- **Link watchdog:** no valid line for 300 ms → motors stop, hazards on
- **Shoot-through by construction:** one direction register per motor, 2 ms
  dead time on every reversal

![The FPGA car](hardware/photos/top.jpg)

The upper deck is new and 3D printed; the lower deck, motors and wheels are
version A's. Photos and the part files: [`hardware/`](hardware/).

![Upper deck, rendered from upper-deck.stl](hardware/mechanical/upper-deck.png)

![Module block diagram](docs/images/architecture.svg)

## Contents

| Path | What it is |
|---|---|
| [`firmware/fpga/`](firmware/fpga/) | Efinity project: Verilog RTL, testbenches, constraints — build and simulation steps |
| [`firmware/esp32/`](firmware/esp32/) | `vehicle_wifi` (phone control) and `usb_bridge` (bench tests) sketches |
| [`tools/`](tools/) | `drive.py` — drive the car from a PC keyboard |
| [`hardware/`](hardware/) | wiring, pin map, photos, BOM additions, 3D-printed upper deck |
| [`docs/design.md`](docs/design.md) | architecture, algorithm, state machines, verification, comparison with A |
| [`docs/presentation.pdf`](docs/presentation.pdf), [`docs/wiring-guide.pdf`](docs/wiring-guide.pdf) | course presentation and printable wiring guide (Turkish) |
| [`media/vehicle-demo.mp4`](media/vehicle-demo.mp4) | the car driving |
| [`prototype/`](prototype/) | what was built, tested and observed |

## Results

| | |
|---|---|
| Testbench checks | 226 / 226 pass |
| State-machine coverage | 148 / 148 transitions in 12 machines |
| Mutation testing | 23 / 23 detectable bugs caught |
| Timing | 64.5 MHz max for a 50 MHz clock |
| Utilisation | 6.8 % of logic elements |

## Quick start

1. Open `firmware/fpga/v2.xml` in Efinity, run the flow, program the board
   (`firmware/fpga/flasha_yukle.bat` writes it to SPI flash).
2. Copy `firmware/esp32/config.example.h` to `firmware/esp32/vehicle_wifi/config.h`,
   set the network name and password, and upload `vehicle_wifi` to the ESP32.
3. Wire it as in [`hardware/`](hardware/), connect a phone to the car's
   network and open `http://192.168.4.1`.
