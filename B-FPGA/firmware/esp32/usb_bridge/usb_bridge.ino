// Bench-test bridge: PC USB serial <-> Serial2, so tools/drive.py can feed the
// FPGA through the vehicle ESP32 without Bluetooth. Same pins as vehicle.ino:
// GPIO17 (TX2) -> FPGA uart_rx, GPIO16 (RX2) unused by the FPGA for now.
// Flash vehicle.ino back when the bench test is done.

#define RXD2 16
#define TXD2 17

void setup() {
  Serial.begin(115200);
  Serial2.begin(115200, SERIAL_8N1, RXD2, TXD2);
}

void loop() {
  while (Serial.available()) Serial2.write(Serial.read());
  while (Serial2.available()) Serial.write(Serial2.read());
}
