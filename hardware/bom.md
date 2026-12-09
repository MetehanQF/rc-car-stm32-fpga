# Bill of Materials - Prototype 01

| Component | Quantity | Purpose |
| STM32F4 Discovery | 1 | Main motor control unit |
| ESP32 DevKit V1 | 2 | Wireless controller and vehicle communication |
| BTS7960B Motor Driver | 2 | DC motor driving |
| DC Motor | 2 | Rear wheel drive |
| 3S2P 18650 Battery Pack | 1 | Main power source |
| BMS Board | 1 | Battery protection |
| LM2596 Buck Converter | 1 | Voltage regulation from battery to 5V |
| HC-SR04 Ultrasonic Sensor | 1 | Distance measurement |
| XT60 Connector | 1 | Main battery connector |
| Wires and Connectors | Various | Power and signal connections |
| 3D Printed Chassis Parts | Various | Mechanical structure |

## Notes

The first prototype was mainly designed to test movement, communication and power distribution.  
The mechanical design was functional but not modular enough for easy maintenance.

## FPGA version (prototype 01b)

Replaces the STM32 and the handheld controller; everything else above stays.

| Component | Quantity | Purpose |
|---|---|---|
| Kuantek TriPi (Efinix Trion T20Q144) | 1 | Motion controller |
| ESP32-S3 board | 1 | Wi-Fi access point for the phone, UART to the FPGA |
| Push buttons | 6 | Direction, speed level, horn |
| LEDs and series resistors | Various | Turn signals, brake, reverse, headlight |
| Perfboard | 2 | Button board, lamp resistor board |
| 3D-printed upper deck and light bars | 1 set | Mounting for the above |
