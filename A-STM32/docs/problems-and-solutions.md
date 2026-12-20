# Problems and Solutions - Prototype 01

Each problem below became a requirement for prototype 02, the rover in
[`../../C-Rover/`](../../C-Rover/). "In prototype 02" says how the rover's
design answers it; the rover is designed and its hull test-printed, so these
are designed in but not yet proven on a running vehicle.

## 1. Motor Noise Problem

### Problem
The motors caused electrical noise during operation.  
This affected the stability of the system and sometimes caused unexpected behavior.

### Possible Causes
- Motor power cables were close to signal cables.
- Grounding was not clean enough.
- Power distribution was not separated properly.
- Motor driver switching noise affected the control system.

### Solutions
- Twist motor power cables.
- Keep motor cables away from signal cables.
- Use better cable routing.
- Add capacitors near power lines.
- Improve common ground connection.
- Separate power and control sections in Prototype 02.

### In prototype 02
Motors, drivers and regulators sit in the hull; the STM32 and the Pi sit on the
lid, in the cabin; the requirements call for power and signal cables in
separate channels. An emergency stop cuts both drivers' enable lines in hardware.

---

## 2. Power Distribution Problem

### Problem
The first prototype power system was functional but not clean enough for a modular robot.

### Possible Causes
- Multiple modules were powered from the same 5V line.
- Current demand changed during motor operation.
- Voltage drops could affect control electronics.

### Solutions
- Use a better power distribution board.
- Separate motor power and logic power.
- Use suitable buck converters for Raspberry Pi and STM32.
- Add protection and filtering components.

### In prototype 02
The pack feeds a 10 A fuse and a main switch first. The logic keeps its LM2596
5 V rail; the Raspberry Pi gets its own XL4016 set to 5.1 V, so the Pi's load
never pulls on the STM32's supply.

---

## 3. Mechanical Modularity Problem

### Problem
The chassis was not modular enough.  
Component replacement and debugging were difficult.

### Solutions
- Design removable mechanical sections.
- Use separate mounting plates.
- Add cable channels.
- Add sensor mounting locations.
- Make the second prototype easier to assemble and repair.

### In prototype 02
Every sensor of the later stages (time-of-flight, IMU, line sensor, camera,
LiDAR) has its mount drawn from the start. The battery comes out through a
hatch underneath, the cabin unscrews from outside, and regulators sit on small
printed trays so a different module needs only a new tray.

---

## 4. Cable Management Problem

### Problem
Cable routing was messy and made debugging difficult.

### Solutions
- Use shorter cables.
- Label all cables.
- Use JST connectors where possible.
- Separate power cables and signal cables.
- Route motor cables away from STM32 and ESP32 signal lines.

### In prototype 02
Cable passes are drawn into the hull and lid, and the sensor cables leave the
bumper through their own hole into the hull. Shorter, labelled cables are still
to be done when the rover is wired.
