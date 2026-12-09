# Prototype 01b — FPGA controller

The prototype 01 vehicle with its STM32 replaced by an FPGA. Built as the
EEE401 HDL course project, as a group of five.

## Purpose

Drive the same car with a hardware-described controller instead of firmware,
and see which of prototype 01's behaviours could be made safe by structure
rather than by careful code.

## What changed

- **Controller:** Kuantek TriPi with an Efinix Trion T20Q144 FPGA, Verilog
- **Remote:** a phone browser over Wi-Fi instead of the handheld Bluetooth
  joystick. The vehicle ESP32 hosts the page and forwards the same `x,y\n` lines
- **On-vehicle buttons:** four directions, speed level, horn; they override the phone
- **Lamps:** turn signals, hazards, brake, reverse and headlight on 3D-printed light bars
- **Upper deck:** new 3D-printed plate holding the TriPi, button board, lamp
  board, battery and ESP32

Power stage, motors, drivers and battery are unchanged.

## Tested

- Driving with the buttons and with the phone; buttons taking over from the phone
- Forward + reverse together stops the car
- Turning Wi-Fi off: motors stop within 300 ms, hazards on, link LED blinks fast
- Speed level 30 → 100 %
- The full design in simulation: 226 checks, every state-machine transition,
  and mutation testing — see [`../../docs/fpga-controller.md`](../../docs/fpga-controller.md)

## Problems observed

- The TriPi is powered from the laptop's USB, so the car is still tethered for
  power to the controller. A 5 V supply for the board from the logic rail is
  the obvious next step, with care for the shared ground.
- Motors, drivers, ESP32, FPGA and laptop all share one ground, so the
  prototype 01 noise problem still applies.
- Wiring between the decks is still point to point.
- The horn output exists in the design but no buzzer was fitted.

Details: [`../../firmware/fpga/`](../../firmware/fpga/), [`../../hardware/fpga/`](../../hardware/fpga/).
