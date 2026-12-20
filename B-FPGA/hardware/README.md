# FPGA version — wiring

Wiring for the FPGA controller ([`../../firmware/fpga/`](../firmware/fpga/)).
Power stage, motors and battery are the same as in prototype 01; see
[`../../A-STM32/hardware/`](../../A-STM32/hardware/).

![Wiring overview](../docs/images/wiring.svg)

![Board wiring](board-wiring.png)

## Power

| From | To | Notes |
|---|---|---|
| Battery, via XT60 | both BTS7960B B+ / B− | motor power |
| Battery | LM2596 input | |
| LM2596 5 V | both BTS7960B VCC, R_EN, L_EN | enables held high |
| LM2596 5 V | vehicle ESP32 VIN | remove while the ESP32 is on USB |
| USB-C from the laptop | TriPi board | the FPGA board's only supply |

Nothing from the battery side powers the FPGA. Only signals and the common
ground cross over. R_IS / L_IS on the drivers are left unconnected.

## Motor drivers — PMOD-1

| FPGA pin | Signal | To |
|---|---|---|
| P1_0 | `sol_rpwm` | left BTS7960B RPWM (forward) |
| P1_1 | `sol_lpwm` | left BTS7960B LPWM (reverse) |
| P1_2 | `sag_rpwm` | right BTS7960B RPWM (forward) |
| P1_3 | `sag_lpwm` | right BTS7960B LPWM (reverse) |
| GND | | driver grounds |

330 Ω in series with each PWM line, close to the FPGA. In the signal names,
`sol` / `sag` are left / right, and `_r` / `_l` are the driver's RPWM / LPWM
inputs — not right and left.

## Lamps — PMOD-2

| FPGA pin | Signal | Lamp |
|---|---|---|
| P2_0 | `lamba_sol_sinyal` | left turn signal |
| P2_1 | `lamba_sag_sinyal` | right turn signal |
| P2_2 | `lamba_fren` | brake |
| P2_3 | `lamba_geri` | reverse |
| P2_4 | `lamba_far` | headlight |

Each line goes through its own series resistor on the lamp board:

![Lamp resistor board](lamp-resistor-board.png)

## Buttons and UART — 40-pin header

| Header pin | FPGA I/O | Signal |
|---|---|---|
| 11 | GPIOR_84 | forward |
| 12 | GPIOR_86 | reverse |
| 13 | GPIOR_85 | left |
| 16 | GPIOR_87 | right |
| 15 | GPIOR_112 | EK1 — horn |
| 18 | GPIOR_113 | EK2 — speed level |
| 14 | | button common, GND |
| 33 | GPIOR_135 | `uart_rx`, from ESP32 GPIO17 through 330 Ω |
| 34 | | ESP32 GND |

Buttons are active low with the FPGA's internal weak pull-ups enabled; no
external resistors.

![Button board layout](button-board-layout.png)

## Board LEDs

| LED | Shows |
|---|---|
| LED1 | 1 Hz heartbeat — the design is running |
| LED2 | phone link: steady when connected, 4 Hz blink when lost |
| LED3 | the phone is driving |
| LED4 | the vehicle is moving |

## Photos

| | |
|---|---|
| ![Top](photos/top.jpg) upper deck: buttons, lamp board, TriPi, battery, ESP32 | ![Lower deck](photos/lower-deck.jpg) lower deck: motors, BTS7960B ×2, LM2596 |
| ![Side](photos/side.jpg) | ![Front](photos/front.jpg) |
| ![Other side](photos/other-side.jpg) | ![Top down](photos/top-down.jpg) |

The upper deck is 3D printed: [`mechanical/upper-deck.step`](mechanical/upper-deck.step)
(STL alongside, part layout in [`mechanical/usage-map.png`](mechanical/usage-map.png)).
[`mechanical/render.py`](mechanical/render.py) renders the STL with VTK:

![Upper deck](mechanical/upper-deck.png)
