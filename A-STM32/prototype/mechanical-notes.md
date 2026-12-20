# Mechanical Assembly Notes - Prototype 01

## Chassis Structure

The first prototype used a two-level chassis, both decks 3D printed in grey
and drawn in Fusion 360 (Rescue Robot V3). The parts are in
[`../hardware/mechanical/`](../hardware/mechanical/).

The lower deck (220 × 160 mm, four standoffs carrying the upper deck) was used for:
- DC motors
- Motor drivers (BTS7960B ×2, on printed posts)
- LM2596 buck converter and power distribution
- The front axle, in a tube moulded into the deck

The upper deck was used for:
- Battery pack, in a printed tray
- STM32F4 Discovery board
- ESP32 communication module
- HC-SR04 on a mini breadboard at the front
- Wiring and control electronics

The wheels are printed rims (Rescue Robot Wheel V1) in rubber tyres. The
handheld controller is a printed box (Rescue Robot Controller V2) with a
window over the ESP32 and a hole for the joystick.

![Chassis](../hardware/mechanical/chassis.png)

## Observations

- The structure worked for basic movement tests.
- The design was not modular enough.
- Accessing electronic components was difficult after assembly.
- Cable routing needed improvement.
- Maintenance and debugging were not practical.

## Problems

- Motor wiring and signal wiring were too close to each other.
- The chassis did not provide enough space for future sensors.
- Battery placement affected weight distribution: the pack sits high, on the
  upper deck.
- Replacing components required partial disassembly.
