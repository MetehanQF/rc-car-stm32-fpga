/* The rover's handheld controller. Board: ESP32S3 Dev Module, 16 MB flash, OPI PSRAM. No libraries needed.
 *
 * app.h decides what is sent and shown; this file is the wiring (C-Rover/docs/kumanda.md, "Elektronik"). Input and
 * radio run in loop(); the screen has a task of its own on the other core, so drawing never delays a stick. */
#include <Preferences.h>
#include <SPI.h>
#include <WiFi.h>
#include <Wire.h>
#include <esp_now.h>
#include <esp_wifi.h>

#include "app.h"
#include "config.h"

static_assert(sizeof RADIO_KEY == 17, "Set RADIO_KEY in config.h: exactly 16 characters, the same as in the rover's bridge");

const uint8_t STICK_PINS[4] = { 1, 2, 4, 5 };           // left x, left y, right x, right y (ADC1)
const uint8_t CELL_PIN = 6;
const uint8_t TFT_LIGHT = 7, TFT_RESET = 8, TFT_COMMAND = 9, TFT_SELECT = 10, TFT_DATA = 11, TFT_CLOCK = 12;
const uint8_t SDA_PIN = 15, SCL_PIN = 16, KNOB_A = 17, KNOB_B = 18, KNOB_BUTTON = 21;
const uint8_t STOP_PIN = 38, LEFT_MOTOR = 39, RIGHT_MOTOR = 40, BUZZER = 41, LIGHT_BAR = 42;
const uint8_t SWITCHES = 0x20, BUTTONS = 0x21;          // the two PCF8574
const uint32_t INPUT_MS = 10, SEND_MS = 20;

App         app;
Knob        knob;
Preferences store;
portMUX_TYPE lock = portMUX_INITIALIZER_UNLOCKED;       // for `app` and `heardReport`: loop, screen task, radio task
ReportPacket heardReport;
int          heardStrength;
bool         reportWaits;

/* ---- radio ---- */
void onRadio(const esp_now_recv_info_t *from, const uint8_t *data, int length) {
  if (length != sizeof heardReport || data[0] != 'S' || memcmp(from->src_addr, ROVER_ADDRESS, 6)) return;
  portENTER_CRITICAL(&lock);
  memcpy(&heardReport, data, sizeof heardReport);
  heardStrength = from->rx_ctrl->rssi;
  reportWaits = true;
  portEXIT_CRITICAL(&lock);
}

bool startRadio() {
  WiFi.mode(WIFI_STA);
  esp_wifi_set_mac(WIFI_IF_STA, CONTROLLER_ADDRESS);
  WiFi.setSleep(false);
  esp_wifi_set_channel(RADIO_CHANNEL, WIFI_SECOND_CHAN_NONE);
  esp_now_peer_info_t peer = {};
  memcpy(peer.peer_addr, ROVER_ADDRESS, 6);
  memcpy(peer.lmk, RADIO_KEY, 16);
  peer.channel = RADIO_CHANNEL;
  peer.ifidx = WIFI_IF_STA;
  peer.encrypt = true;
  return esp_now_init() == ESP_OK && esp_now_set_pmk((const uint8_t *)RADIO_KEY) == ESP_OK &&
         esp_now_add_peer(&peer) == ESP_OK && esp_now_register_recv_cb(onRadio) == ESP_OK;
}

/* ---- screen: ILI9341, 320 x 240 ---- */
uint16_t    *frame;
const SPISettings TFT_SPEED(40000000, MSBFIRST, SPI_MODE0);

void tell(uint8_t command, std::initializer_list<uint8_t> values = {}) {
  digitalWrite(TFT_COMMAND, LOW);
  SPI.transfer(command);
  digitalWrite(TFT_COMMAND, HIGH);
  for (uint8_t v : values) SPI.transfer(v);
}

void startScreen() {
  pinMode(TFT_COMMAND, OUTPUT);
  pinMode(TFT_SELECT, OUTPUT);
  pinMode(TFT_RESET, OUTPUT);
  digitalWrite(TFT_RESET, LOW);
  delay(20);
  digitalWrite(TFT_RESET, HIGH);
  delay(150);
  SPI.begin(TFT_CLOCK, -1, TFT_DATA, -1);
  SPI.beginTransaction(TFT_SPEED);                      // nothing else is on this bus
  digitalWrite(TFT_SELECT, LOW);
  tell(0x01);                                           // reset
  delay(150);
  tell(0xC0, { 0x23 });                                 // supply voltages
  tell(0xC1, { 0x10 });
  tell(0xC5, { 0x3E, 0x28 });
  tell(0xC7, { 0x86 });
  tell(0x36, { SCREEN_FLIPPED ? 0xE8 : 0x28 });         // lying on its side
  tell(0x3A, { 0x55 });                                 // 16 bits per point
  tell(0xB1, { 0x00, 0x18 });                           // 79 Hz
  tell(0xB6, { 0x08, 0x82, 0x27 });
  tell(0x2A, { 0, 0, 319 >> 8, 319 & 255 });
  tell(0x2B, { 0, 0, 0, 239 });
  tell(0x11);
  delay(120);
}

void screenTask(void *) {
  static App shown;                                     // a copy, so that drawing holds nobody up
  Picture picture = { frame };
  bool first = true;
  for (;;) {
    portENTER_CRITICAL(&lock);
    shown = app;
    portEXIT_CRITICAL(&lock);
    shown.draw(picture, millis());
    tell(0x2C);
    SPI.writePixels(frame, Picture::WIDTH * Picture::HEIGHT * 2);
    if (first) tell(0x29);                              // on, now that there is something to see
    first = false;
    ledcWrite(TFT_LIGHT, shown.settings.brightness * 255 / 100);
    delay(40);
  }
}

/* ---- the rest of the pins ---- */
void IRAM_ATTR onKnob() { knob.contacts(digitalRead(KNOB_A), digitalRead(KNOB_B)); }

bool readExpander(uint8_t address, uint8_t &value) {
  if (Wire.requestFrom(address, (uint8_t)1) != 1) return false;
  value = (uint8_t)Wire.read();
  return true;
}

void showLights(const Colour *light) {                  // WS2812: 0.4 us high for a 0, 0.8 us for a 1
  static rmt_data_t bits[8 * 24];
  int n = 0;
  for (int i = 0; i < 8; i++) {
    uint32_t grb = (uint32_t)light[i].g << 16 | (uint32_t)light[i].r << 8 | light[i].b;
    for (int b = 23; b >= 0; b--) {
      bool one = grb >> b & 1;
      bits[n].level0 = 1; bits[n].duration0 = one ? 8 : 4;
      bits[n].level1 = 0; bits[n].duration1 = one ? 4 : 8;
      n++;
    }
  }
  rmtWriteAsync(LIGHT_BAR, bits, n);
}

Raw read() {
  Raw raw = {};
  for (int i = 0; i < 4; i++) {
    uint32_t sum = 0;
    for (int k = 0; k < 4; k++) sum += analogReadMilliVolts(STICK_PINS[i]);
    raw.axis[i] = (uint16_t)(sum / 4);
  }
  raw.expanders = readExpander(SWITCHES, raw.switches) && readExpander(BUTTONS, raw.buttons);
  raw.stop = digitalRead(STOP_PIN) == (STOP_OPENS_WHEN_PRESSED ? HIGH : LOW);
  return raw;
}

void setup() {
  Serial.begin(115200);
  for (uint8_t pin : { LEFT_MOTOR, RIGHT_MOTOR, BUZZER }) { pinMode(pin, OUTPUT); digitalWrite(pin, LOW); }
  pinMode(STOP_PIN, INPUT_PULLUP);
  for (uint8_t pin : { KNOB_A, KNOB_B, KNOB_BUTTON }) pinMode(pin, INPUT_PULLUP);
  attachInterrupt(KNOB_A, onKnob, CHANGE);
  attachInterrupt(KNOB_B, onKnob, CHANGE);
  Wire.begin(SDA_PIN, SCL_PIN, 100000);
  Wire.setTimeOut(4);                                   // a stuck switch board must not hold up the sticks
  for (uint8_t address : { SWITCHES, BUTTONS }) { Wire.beginTransmission(address); Wire.write(0xFF); Wire.endTransmission(); }
  rmtInit(LIGHT_BAR, RMT_TX_MODE, RMT_MEM_NUM_BLOCKS_1, 10000000);
  ledcAttach(TFT_LIGHT, 5000, 8);
  ledcWrite(TFT_LIGHT, 0);

  store.begin("controller");
  Settings kept;
  if (store.getBytes("settings", &kept, sizeof kept) == sizeof kept && kept.brightness >= 10 && kept.brightness <= 100) app.settings = kept;

  bool radio = startRadio();
  frame = (uint16_t *)malloc(Picture::WIDTH * Picture::HEIGHT * 2);
  if (frame) {
    startScreen();
    xTaskCreatePinnedToCore(screenTask, "screen", 6000, nullptr, 1, nullptr, 0);
  }
  Serial.printf("rover controller: radio %s, screen %s\n", radio ? "on" : "FAILED", frame ? "on" : "FAILED (memory)");
}

void loop() {
  static uint32_t lastInput, lastSend, lastCell, pressedSince;
  static bool counted;
  uint32_t now = millis();
  if (now - lastInput < INPUT_MS) { delay(1); return; }
  lastInput = now;

  Raw raw = read();
  bool held = digitalRead(KNOB_BUTTON) == LOW, pressed = false;
  if (!held) { pressedSince = now; counted = false; }
  else if (!counted && now - pressedSince >= 30) pressed = counted = true;
  int clicks = knob.take();

  Outputs out;
  StickPacket packet;
  bool send = now - lastSend >= SEND_MS, save;
  Settings settings;
  uint16_t cell = 0;
  if (now - lastCell >= 100) { lastCell = now; cell = (uint16_t)(2 * analogReadMilliVolts(CELL_PIN)); }

  portENTER_CRITICAL(&lock);
  if (reportWaits) { app.report(heardReport, heardStrength, now); reportWaits = false; }
  app.input(raw, now);
  if (clicks) app.turned(clicks);
  if (pressed) app.pressed();
  if (cell) app.battery(cell);
  if (send) app.packet(packet);
  app.outputs(out, now);
  save = app.save;
  app.save = false;
  settings = app.settings;
  portEXIT_CRITICAL(&lock);

  if (send) {
    lastSend = now;
    esp_now_send(ROVER_ADDRESS, (const uint8_t *)&packet, sizeof packet);
  }
  digitalWrite(LEFT_MOTOR, out.left_motor);
  digitalWrite(RIGHT_MOTOR, out.right_motor);
  digitalWrite(BUZZER, out.buzzer);
  showLights(out.light);
  if (save) store.putBytes("settings", &settings, sizeof settings);
}
