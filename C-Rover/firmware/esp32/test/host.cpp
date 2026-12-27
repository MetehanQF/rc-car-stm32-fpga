/* The real bridge.ino and the STM32's real program (on its test bench, stm32/test/bench.c) in one library, wired to
 * each other the way the car is. tools/simulate.py builds it and calls the functions below. */
#include "../bridge/bridge.ino"

extern "C" {
#include "bench.h"
}

uint32_t fakeMillis;
FakeSerial Serial, Serial2;

static bench_t bench;
static bool stm32On;
static std::string wire;                    // what the bridge has sent to the STM32 since the last look

extern "C" {

void host_start() {
  setup();
  bench_init(&bench);
  bench.battery_mv = 0;
  stm32On = true;
}

void host_millisecond() {                   // both main loops
  fakeMillis++;
  loop();
  while (!Serial2.out.empty()) {
    uint8_t byte = Serial2.out.front();
    Serial2.out.pop_front();
    wire += (char)byte;
    if (stm32On) bench_type(&bench, PORT_RADIO, &byte, 1);
  }
  if (!stm32On) return;
  bench_run(&bench, 1);
  Serial2.in.insert(Serial2.in.end(), bench.sent[PORT_RADIO], bench.sent[PORT_RADIO] + bench.sent_length[PORT_RADIO]);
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
void host_controller(const char *line) { bench_type(&bench, PORT_RADIO, line, (unsigned)strlen(line)); }
void host_stm32(bool on) { if (on && !stm32On) bench_restart(&bench); stm32On = on; }
void host_emergency(bool pressed) { bench.emergency = pressed; }
void host_battery(int mv) { bench.battery_mv = (uint16_t)mv; }
void host_distance(int sensor, int mm) { bench.tof[sensor].status = 9; bench.tof[sensor].mm = (uint16_t)mm; }
int host_state() { return bench.rover.drive.out.state; }
int host_left() { return bench.left; }
int host_right() { return bench.right; }

bool host_radio_on() { return radio.on && radio.peer.encrypt && !memcmp(radio.peer.lmk, "0123456789abcdef", 16); }
void host_radio(const uint8_t *from, const uint8_t *data, int length) {     // a packet arrives by ESP-NOW
  esp_now_recv_info_t info = { from };
  if (radio.heard) radio.heard(&info, data, length);
}
int host_radio_sent(uint8_t *data) {                                        // the next one it sent, or 0
  if (radio.sent.empty()) return 0;
  std::string packet = radio.sent.front();
  radio.sent.pop_front();
  memcpy(data, packet.data(), packet.size());
  return (int)packet.size();
}
}
