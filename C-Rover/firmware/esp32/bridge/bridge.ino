/* The rover's radio bridge: listens to the handheld controller (ESP-NOW) and serves the phone page, passes what
 * they ask for to the STM32, and what the STM32 reports back to them. Board: ESP32 Dev Module. Library:
 * WebSockets (Markus Sattler).
 *
 * It decides nothing about driving. Who may drive and when to stop is the STM32's business
 * (C-Rover/docs/kumanda.md); the one rule that must hold here is that every message is passed on once and never
 * repeated. If its sender goes quiet, so does this, and the STM32 stops the rover. */
#include <DNSServer.h>
#include <ESPmDNS.h>
#include <WebServer.h>
#include <WebSocketsServer.h>
#include <WiFi.h>
#include <esp_now.h>
#include <esp_wifi.h>

#include "config.h"
#include "page.h"
#include "radio.h"

static_assert(sizeof WIFI_AP_PASSWORD > 8 && sizeof WIFI_AP_PASSWORD <= 64,
              "Set WIFI_AP_PASSWORD in config.h: 8 to 63 characters");
#ifndef RADIO_KEY
#error "config.h is older than config.example.h: copy RADIO_KEY over from there"
#endif
static_assert(sizeof RADIO_KEY == 17 || sizeof RADIO_KEY == 1, "RADIO_KEY in config.h: exactly 16 characters, or none");

const uint8_t  NOBODY = 255;
const uint32_t DRIVER_QUIET_MS = 1000;      // a driving phone this quiet gives way to a new one
const uint32_t STM32_QUIET_MS = 500;        // it reports every 100 ms
const uint32_t REPORT_MS = 100;             // to the controller

const IPAddress  ADDRESS(192, 168, 4, 1);
WebServer        web(80);
WebSocketsServer ws(81);
DNSServer        dns;

uint8_t  driver = NOBODY;                   // the one phone that may drive
uint32_t driverHeard, stm32Heard, silenceTold;

uint16_t crc16(const char *text, size_t length) {       // CRC-16/CCITT-FALSE, as in stm32/logic/link.c
  uint16_t crc = 0xFFFF;
  while (length--) {
    crc ^= (uint16_t)((uint8_t)*text++ << 8);
    for (int bit = 0; bit < 8; bit++) crc = (crc & 0x8000) ? (crc << 1) ^ 0x1021 : crc << 1;
  }
  return crc;
}

// Adds checksum and newline, and sends the line.
void sendLine(char *line, int n, size_t space) {
  n += snprintf(line + n, space - n, "*%04X\n", (unsigned)crc16(line, n));
  Serial2.write((const uint8_t *)line, n);
}

// "<throttle>,<steering>,<speed>" becomes "T,<sequence>,<throttle>,<steering>,<speed>*<crc>". Only the characters
// are checked here, so that nothing but one T line can come out; the STM32 checks the numbers.
bool passToStm32(const uint8_t *text, size_t length) {
  static uint16_t sequence;
  if (length == 0 || length > 20) return false;
  for (size_t i = 0; i < length; i++)
    if (!(text[i] >= '0' && text[i] <= '9') && text[i] != ',' && text[i] != '-') return false;
  char line[48];
  int n = snprintf(line, sizeof line, "T,%u,%.*s", (unsigned)sequence++, (int)length, (const char *)text);
  sendLine(line, n, sizeof line);
  return true;
}

/* ---- the handheld controller ---- */
portMUX_TYPE stickLock = portMUX_INITIALIZER_UNLOCKED;
StickPacket  stick;                         // the newest packet, until it is passed on
bool         stickWaits;
ReportPacket report;

// Runs in the radio's own task. Only the newest packet counts: two at once would only mean an older command first.
void onRadio(const esp_now_recv_info_t *from, const uint8_t *data, int length) {
  if (length != sizeof stick || data[0] != 'K' || memcmp(from->src_addr, CONTROLLER_ADDRESS, 6)) return;
  portENTER_CRITICAL(&stickLock);
  memcpy(&stick, data, sizeof stick);
  stickWaits = true;
  portEXIT_CRITICAL(&stickLock);
}

void passStickOn() {
  StickPacket p;
  portENTER_CRITICAL(&stickLock);
  bool waits = stickWaits;
  p = stick;
  stickWaits = false;                       // once, and never again
  portEXIT_CRITICAL(&stickLock);
  if (!waits) return;
  char line[64];
  int n = snprintf(line, sizeof line, "K,%u,%d,%d,%d,%d,%u,%u", p.sequence, p.axis[0], p.axis[1], p.axis[2], p.axis[3],
                   p.switches, p.buttons);
  sendLine(line, n, sizeof line);
}

bool radioOn;

bool startRadio() {                         // after the phone's network is up: they share the channel
  if (sizeof RADIO_KEY == 1) return false;
  esp_now_peer_info_t peer = {};
  memcpy(peer.peer_addr, CONTROLLER_ADDRESS, 6);
  memcpy(peer.lmk, RADIO_KEY, 16);
  peer.channel = RADIO_CHANNEL;
  peer.ifidx = WIFI_IF_AP;
  peer.encrypt = true;
  return esp_now_init() == ESP_OK && esp_now_set_pmk((const uint8_t *)RADIO_KEY) == ESP_OK &&
         esp_now_add_peer(&peer) == ESP_OK && esp_now_register_recv_cb(onRadio) == ESP_OK;
}

void tellController() {
  static uint32_t told;
  if (!radioOn || millis() - told < REPORT_MS) return;
  told = millis();
  report.kind = 'S';
  report.stm32 = millis() - stm32Heard <= STM32_QUIET_MS && stm32Heard != 0;
  esp_now_send(CONTROLLER_ADDRESS, (const uint8_t *)&report, sizeof report);
}

void tellDriver(const char *text) {
  if (driver != NOBODY) ws.sendTXT(driver, text);
}

// The numbers of a line whose checksum is right: "S,<sequence>,<a>,<b>..." gives a, b...
int numbers(const char *line, long *value, int most) {
  int n = 0;
  const char *p = strchr(line, ',');
  if (p) p = strchr(p + 1, ',');
  for (; p && n < most; p = strchr(p + 1, ',')) value[n++] = strtol(p + 1, nullptr, 10);
  return n;
}

// Status lines go to the phone without their checksum: "S,<sequence>,<state>,<left>,<right>,<pi>,<limit>,<battery mV>".
void readStm32() {
  static char line[64];
  static size_t length;
  while (Serial2.available()) {
    char c = (char)Serial2.read();
    if (c != '\n') {
      if (length < sizeof line - 1) line[length++] = c;
      continue;
    }
    line[length] = '\0';
    if (length > 6 && line[length - 5] == '*' && strtoul(line + length - 4, nullptr, 16) == crc16(line, length - 5)) {
      line[length - 5] = '\0';
      long v[6];
      if (line[0] == 'S' && numbers(line, v, 6) == 6) {         // state, left, right, Pi, limit, battery
        stm32Heard = millis();
        tellDriver(line);
        report.state = (uint8_t)v[0]; report.left = (int16_t)v[1]; report.right = (int16_t)v[2]; report.pi = (uint8_t)v[3];
        report.battery = (uint16_t)v[5];
      } else if (line[0] == 'D' && numbers(line, v, 5) == 5) {
        for (int i = 0; i < 5; i++) report.range[i] = (int16_t)v[i];
      }
    }
    length = 0;
  }
}

void onPhone(uint8_t phone, WStype_t type, uint8_t *data, size_t length) {
  if (type == WStype_CONNECTED) {
    if (driver != NOBODY && millis() - driverHeard < DRIVER_QUIET_MS) {
      ws.sendTXT(phone, "BUSY");
      ws.disconnect(phone);
      return;
    }
    // A phone that lost the network comes back before its old connection is given up: do not lock it out.
    uint8_t previous = driver;
    driver = phone;
    driverHeard = millis();
    if (previous != NOBODY) ws.disconnect(previous);
    ws.sendTXT(phone, "OK");
    Serial.printf("phone %u drives\n", phone);
  } else if (type == WStype_DISCONNECTED && phone == driver) {
    driver = NOBODY;
    Serial.printf("phone %u left\n", phone);
  } else if (type == WStype_TEXT && phone == driver && passToStm32(data, length)) {
    driverHeard = millis();
  }
}

// In a task of its own: a second phone loading the page slowly must not hold up the one that is driving.
void webTask(void *) {
  for (;;) {
    dns.processNextRequest();
    web.handleClient();
    delay(2);
  }
}

void setup() {
  Serial.begin(115200);
  Serial2.begin(115200, SERIAL_8N1, STM32_RX_PIN, STM32_TX_PIN);

  WiFi.mode(WIFI_AP);
  WiFi.softAPConfig(ADDRESS, ADDRESS, IPAddress(255, 255, 255, 0));
  esp_wifi_set_mac(WIFI_IF_AP, ROVER_ADDRESS);
  bool open = WiFi.softAP(WIFI_AP_SSID, WIFI_AP_PASSWORD, RADIO_CHANNEL);
  WiFi.setSleep(false);                                 // sleeping between packets would delay them

  radioOn = startRadio();

  dns.start(53, "*", ADDRESS);                          // every name leads here, so the phone offers the page
  MDNS.begin("rover");
  web.on("/", [] {
    web.sendHeader("Cache-Control", "no-store");
    web.send_P(200, "text/html; charset=utf-8", PAGE);
  });
  web.onNotFound([] {
    web.sendHeader("Location", "http://192.168.4.1/");
    web.send(302, "text/plain", "");
  });
  web.begin();
  xTaskCreatePinnedToCore(webTask, "web", 8192, nullptr, 1, nullptr, 0);

  ws.begin();
  ws.onEvent(onPhone);
  ws.enableHeartbeat(1000, 600, 2);                     // gives up a vanished phone after about 3 s

  Serial.printf("\nrover bridge: network %s %s, page http://192.168.4.1, controller %s\n", WIFI_AP_SSID,
                open ? "open" : "FAILED", radioOn ? "listening" : sizeof RADIO_KEY == 1 ? "none (no RADIO_KEY)" : "FAILED");
}

void loop() {
  ws.loop();
  passStickOn();
  readStm32();
  tellController();
  uint32_t now = millis();
  if (now - stm32Heard > STM32_QUIET_MS && now - silenceTold > STM32_QUIET_MS) {
    silenceTold = now;
    tellDriver("-");
  }
}
