/* The real bridge.ino and the real STM32 driving logic in one library, wired to each other the way the car is.
 * tools/simulate.py builds it and calls the functions below. */
#include "../bridge/bridge.ino"

extern "C" {
#include "drive.h"
}

uint32_t fakeMillis;
FakeSerial Serial, Serial2;

static drive_t rover;
static sensors_t sensors;
static bool stm32On;
static std::string wire;                    // what the bridge has sent to the STM32 since the last look

extern "C" {

void host_start() {
  setup();
  drive_init(&rover, fakeMillis);
  stm32On = true;
}

void host_millisecond() {                   // rover_pass() of stm32/logic/rover.c, without the sensors, and the bridge's
  fakeMillis++;
  loop();
  while (!Serial2.out.empty()) {
    uint8_t byte = Serial2.out.front();
    Serial2.out.pop_front();
    wire += (char)byte;
    if (stm32On) drive_radio_byte(&rover, byte, fakeMillis);
  }
  if (!stm32On) return;
  if (fakeMillis % 5 == 0) drive_step(&rover, &sensors, fakeMillis);
  if (fakeMillis % 100 == 0) {
    char text[LINE_SPACE];
    unsigned n = drive_status(&rover, text);
    Serial2.in.insert(Serial2.in.end(), text, text + n);
  }
}

void host_phone(int phone, int type, const char *text, int length) {
  std::string copy(text, (size_t)length);
  ws.event((uint8_t)phone, (WStype_t)type, (uint8_t *)&copy[0], copy.size());
}

int host_message(char *text, int size) {    // the next one for a phone: returns which phone, or -1
  if (ws.sent.empty()) return -1;
  auto message = ws.sent.front();
  ws.sent.pop_front();
  snprintf(text, (size_t)size, "%s", message.text.c_str());
  return message.phone;
}

const char *host_http(const char *path) {
  web.answer.clear();
  strcmp(path, "/") ? web.other() : web.page();
  return web.answer.c_str();
}

const char *host_wire() {
  static std::string last;
  last.swap(wire);
  wire.clear();
  return last.c_str();
}

void host_from_stm32(const char *text) { while (*text) Serial2.in.push_back((uint8_t)*text++); }
void host_controller(const char *line) { while (*line) drive_radio_byte(&rover, (uint8_t)*line++, fakeMillis); }
void host_stm32(bool on) { if (on && !stm32On) drive_init(&rover, fakeMillis); stm32On = on; }
void host_emergency(bool pressed) { sensors.emergency = pressed; }
void host_battery(int mv) { sensors.battery_mv = (uint16_t)mv; }
int host_state() { return rover.out.state; }
int host_left() { return rover.out.left; }
int host_right() { return rover.out.right; }
}
