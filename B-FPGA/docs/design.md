# FPGA controller

The same vehicle has been driven by two different motion controllers. The
first is the STM32F407 described in [`architecture.md`](../../A-STM32/docs/architecture.md). The
second replaces it with an FPGA — a Kuantek TriPi board carrying an Efinix
Trion T20Q144 — and was built as the EEE401 HDL course project.

Same chassis, same BTS7960B drivers, same battery and LM2596 rail, same
`x,y\n` command line over UART. Only the box in the middle changed, so the two
implementations can be compared directly.

Source: [`../firmware/fpga/`](../firmware/fpga/).

## What changed around the controller

| | STM32 version | FPGA version |
|---|---|---|
| Motion controller | STM32F407 Discovery | Kuantek TriPi, Trion T20Q144 |
| Language | C, STM32 HAL | Verilog-2001 |
| Remote | handheld ESP32 joystick, Bluetooth SPP | phone browser, Wi-Fi AP + WebSocket on the vehicle ESP32 |
| Vehicle ESP32 sketch | `firmware/esp32/vehicle/` | `firmware/esp32/vehicle_wifi/` |
| On-vehicle control | — | 6 buttons: four directions, speed level, horn |
| Lamps | — | turn signals, hazards, brake, reverse, headlight |
| Status | — | 4 board LEDs |
| Link loss | last command stays until the next line | 300 ms watchdog stops the motors |
| Distance sensor | HC-SR04 measured | not used |

The phone page is served by the vehicle ESP32 itself; it loads nothing from
the internet. The ESP32 still only forwards: it checks that a line is two
numbers in 0..4095 and passes it on once. It never repeats the last command on
its own, so if the phone goes quiet the FPGA's watchdog is what stops the car.

## Architecture

![Module block diagram](images/architecture.svg)

Top row is the drive path, bottom row the phone path. Every block runs off the
same 50 MHz clock; a power-on reset holds the whole design for 2²⁰ cycles
(about 21 ms) after configuration.

- **Buttons** are synchronised with two flip-flops and debounced separately:
  a button must hold the same level for 20 ms before its output changes.
  Forward + reverse together, or left + right together, cancel that axis.
- **Phone path**: UART receiver → line parser → joystick mapping. The parser
  starts in its error state, so a line caught half-way at power-up is never
  used. A bad character, a fifth digit, a value over 4095 or a framing error
  marks the line bad and it is dropped whole.
- **Drive selector**: any direction button pressed → buttons drive. Otherwise,
  a valid line within the last 300 ms → the phone drives. Otherwise → stop.
- **Mixer and speed level**: left = throttle + steering, right = throttle −
  steering, then scaled by the speed level (30 / 50 / 75 / 100 %).
- **Motor PWM**: 20 kHz. Direction is a single register, so RPWM and LPWM
  cannot both be high by construction. A reversal first turns both off for
  2 ms, then changes direction at a PWM period boundary.
- **Lamps** read the selected speeds, the mode and the link state.

## The algorithm, as a flowchart

![Algorithm flowchart](images/algorithm.svg)

On the FPGA none of this is sequential — all of it happens in parallel on
every clock edge. The flowchart shows the path data takes within one cycle.

## State machines

Twelve state machines in total. Each state is drawn with its binary code, so
the diagrams can be checked against the RTL bit for bit.

| | |
|---|---|
| ![Debounce](images/fsm-debounce.svg) | ![Line parser](images/fsm-line-parser.svg) |
| ![Watchdog](images/fsm-watchdog.svg) | ![Drive selector](images/fsm-drive-select.svg) |
| ![Motor direction](images/fsm-motor.svg) | ![Brake light](images/fsm-brake.svg) |

## Verification

| Measure | Result |
|---|---|
| Testbench checks | 226 / 226 pass |
| State-machine coverage | 148 / 148 transitions in 12 machines |
| Mutation testing | 24 injected bugs: 23 caught, 1 behaviourally equivalent |
| Diagram vs RTL | 0 mismatches |
| Timing | 64.5 MHz max for a 50 MHz clock |
| Utilisation | 6.8 % of logic elements |

Mutation testing is what gives the pass rate meaning: a testbench that still
passes after a deliberate bug is introduced is not testing that behaviour.

Waveforms from the simulations, viewed in Surfer:

| | |
|---|---|
| ![Four buttons](images/wave-buttons.png) four directions pressed in turn, each with contact bounce | ![Bounce](images/wave-button-bounce.png) output changes only after 20 ms of a steady input |
| ![UART line](images/wave-uart-line.png) one `x,y` line arriving and becoming a command | ![Watchdog](images/wave-watchdog.png) link lost: motors stop 300 ms after the last line |
| ![Dead time](images/wave-motor-dead-time.png) reversal: both bridge inputs off for 2 ms | ![Speed levels](images/wave-speed-levels.png) duty cycle at the four speed levels |
| ![Lamps](images/wave-lamps.png) turn signals, brake hold and reverse light | ![Full system](images/wave-full-system.png) whole design: buttons, phone, both motors and lamps |

Corner cases and the fixes between v2.0 and v2.1, most shown before and after:

| | |
|---|---|
| ![Conflict](images/v2.1/k_celiski.png) phone driving forward while conflicting buttons are pressed, v2.0 vs v2.1 | ![Framing error](images/v2.1/k_cerceve.png) framing errors: v2.0 acted on the corrupted lines, v2.1 drops them and waits for a clean one |
| ![Debounce boundary](images/v2.1/k_debounce_sinir.png) presses of 19 ms and 999 clocks are rejected, 20 ms and longer accepted | ![Stale command](images/v2.1/k_eski_komut.png) link restored: v2.0 applied the old command for one clock, v2.1 does not |
| ![PWM alignment](images/v2.1/k_pwm_hiza.png) reversal: in v2.1 the first pulse starts exactly on a PWM period boundary | ![Brake at 50 MHz](images/v2.1/k_fren_50mhz.png) brake light held 500 ms after a slow-down line, at the real 50 MHz clock |
| ![System at 50 MHz](images/v2.1/k_sistem_50mhz.png) whole design at 50 MHz | ![System testbench](images/v2.1/k_sistem_tb_top.png) whole design, `tb_top` |

The VCD files behind these are in [`../firmware/fpga/sim/dalga/`](../firmware/fpga/sim/dalga/),
and the coverage and mutation results in
[`../firmware/fpga/sim/sonuclar/`](../firmware/fpga/sim/sonuclar/).

Diagram and waveform labels are in Turkish, matching the RTL.

The course presentation is in [`presentation.pdf`](presentation.pdf) and the
printable wiring guide in [`wiring-guide.pdf`](wiring-guide.pdf), both in Turkish.

## Comparing the two

The STM32 version answers "does the vehicle work"; the FPGA version mostly
answers "can the safety rules be made structural rather than procedural".

- **Shoot-through.** On the STM32 the opposite channel is written to zero in
  code. On the FPGA there is one direction register and no state in which
  both outputs are on — there is nothing to forget.
- **Link loss.** The STM32 keeps the last speed. The FPGA stops within 300 ms
  and switches on the hazard lights.
- **Timing.** Debounce, UART sampling, PWM, the watchdog and the lamp blink
  rates all count clock cycles in parallel hardware; none of them can delay
  another.
- **Cost.** The STM32 code is far shorter and easier to change. The FPGA
  needed a testbench per module to be trusted.

Not measured on the bench: the FPGA outputs were checked on the car by
driving it, not with an oscilloscope.
