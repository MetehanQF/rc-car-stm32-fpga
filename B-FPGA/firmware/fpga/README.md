# FPGA controller

The second motion controller for the vehicle: the STM32F407 replaced by a
**Kuantek TriPi** board with an **Efinix Trion T20Q144** FPGA. Written in
Verilog-2001, one 50 MHz clock, built with **Efinity 2024.1**.

The command protocol is unchanged — the FPGA receives the same `x,y\n` lines at
115200 baud that the STM32 did — so the radio side and the power stage are the
same. What the FPGA adds is direct button control, vehicle lamps and a status
panel. Design notes: [`../../docs/design.md`](../../docs/design.md).

Identifiers and comments in the RTL are in Turkish (it was written as a course
project for EEE401); the tables below give the English meaning.

## Layout

```
rtl/            synthesisable design (v2.1)
sim/            testbenches and the scripts that run them
  dalga/          VCD waveforms from the simulations (open in Surfer)
  sonuclar/       coverage and mutation results, Efinity timing and placement reports
tb/             first, shorter testbenches for four modules — superseded by sim/
outflow/        the v2.1 build that was flashed: v2.bit / v2.hex and Efinity reports
arsiv/v2.0/     the previous release (RTL, testbenches, build), kept for comparison
fpga_arac_v2_tum.v  the whole v2.1 design in one file
v2.xml          Efinity project (device, file list, flow settings)
v2.peri.xml     Interface Designer: pin assignment, PLL, pull-ups
v2.sdc          timing constraints
*.bat           build and programming shortcuts (Windows, Efinity in C:\Efinity\2024.1)
```

## Modules

| File | Role |
|---|---|
| `top.v` | top level: power-on reset, wiring, board LED status panel |
| `buton_giris.v` | buttons: 2-FF synchroniser, 20 ms debounce per button, conflict rule, speed level |
| `kumanda_alici.v` | phone link: wraps the three modules below and the 300 ms watchdog |
| `uart_rx.v` | 115200 8N1 receiver with framing-error flag |
| `cmd_parser.v` | `x,y\n` line parser; a bad line is dropped whole |
| `joystick_map.v` | centre (2048), deadzone (±200), scale to throttle / steering |
| `surus_secici.v` | drive selector: buttons win over the phone; neither → stop |
| `diff_mixer.v` | left = throttle + steering, right = throttle − steering, clamped |
| `motor_pwm.v` | 20 kHz PWM, one direction register, 2 ms dead time on reversal |
| `lamba_kontrol.v` | turn signals, hazard lights, brake light, reverse light, headlight |

## Inputs and outputs

| Signal | Meaning |
|---|---|
| `btn_ileri_n`, `btn_geri_n`, `btn_sol_n`, `btn_sag_n` | forward, reverse, left, right buttons (active low) |
| `btn_ek2_n` | speed level: 30 → 50 → 75 → 100 % |
| `btn_ek1_n` | horn (output exists, no buzzer fitted) |
| `uart_rx` | command line from the vehicle ESP32 |
| `sol_rpwm`, `sol_lpwm`, `sag_rpwm`, `sag_lpwm` | left / right BTS7960 forward (RPWM) and reverse (LPWM) |
| `lamba_*` | left / right signal, brake, reverse, headlight |
| `led[3:0]` | board LEDs: heartbeat, link (fast blink when lost), phone mode, moving |

Pin numbers and wiring: [`../../hardware/`](../../hardware/).

## Building

Open `v2.xml` in Efinity and run the full flow, or run `derle.bat`. The
bitstream lands in `outflow/`. The committed `outflow/` is the v2.1 build that
was written to the board, so it can be programmed without rebuilding.

Programming, with the board on USB:

| Script | Does |
|---|---|
| `karta_yukle.bat` | load `outflow/v2.bit` over JTAG — lost on power-off |
| `flasha_yukle.bat` | write the bitstream to SPI flash — the board boots it on its own |
| `flashi_sil.bat` | erase the SPI flash |

The TriPi's FT4232H needs the libusb driver on interfaces A and B (Zadig)
before Efinity's programmer can see it.

Result on T20Q144, speed grade C4: **64.5 MHz** maximum against the 50 MHz
requirement (setup slack +4.5 ns, hold +0.31 ns), **1344 / 19 728** logic
elements (6.8 %), 4 / 36 multipliers.

## Simulation

The testbenches run on Yosys CXXRTL, so no Icarus install is needed:

```bash
pip install yowasp-yosys          # a C++ compiler must also be on PATH
python sim/tb_calistir.py tb_buton_giris
python sim/tb_calistir.py tb_motor_pwm --vcd rpwm,lpwm,hiz
python sim/tum_testler.py         # every testbench, 4 in parallel, plus coverage
```

They are written as clocked step machines, so they also run unchanged under
Icarus:

```bash
iverilog -g2005 -o sim.out sim/tb_buton_giris.v sim/tb_uart_verici.v rtl/*.v && vvp sim.out
```

`--vcd` writes a waveform that opens in [Surfer](https://surfer-project.org).
`kapsama.py` measures state and transition coverage of the twelve state
machines; `mutasyon.py` injects deliberate bugs into the RTL and checks that
the testbenches catch them.

| Testbench | Covers |
|---|---|
| `tb_buton_giris` | bounce, exact 20 ms boundary, conflicts, speed level |
| `tb_kumanda_alici` | UART framing, parser error cases, watchdog timing |
| `tb_joystick_map` | centre, deadzone, scaling, extremes |
| `tb_surus_secici` | priority between buttons, phone and stop |
| `tb_motor_pwm` | duty cycle, dead time, reversal at the period boundary |
| `tb_lamba_kontrol` | signal threshold, hazards, brake hold, reverse, headlight |
| `tb_top`, `tb_top_50mhz` | the whole design, scaled clock and real 50 MHz |
| `tb_buton_dort` | demonstration: the four direction buttons pressed in turn with bounce |
