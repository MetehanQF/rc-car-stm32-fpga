/* Just enough of the ESP32 libraries to run bridge.ino on a computer. host.cpp puts the STM32's driving logic
 * at the other end of Serial2, and the messages for the phones into a queue. */
#pragma once
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <deque>
#include <functional>
#include <string>

#define PROGMEM
#define SERIAL_8N1 0

extern uint32_t fakeMillis;
inline uint32_t millis() { return fakeMillis; }
inline void delay(uint32_t) {}
inline void xTaskCreatePinnedToCore(void (*)(void *), const char *, uint32_t, void *, int, void *, int) {}

struct FakeSerial {
  std::deque<uint8_t> in, out;
  void begin(uint32_t, int = 0, int = 0, int = 0) {}
  int available() { return (int)in.size(); }
  int read() { int c = in.front(); in.pop_front(); return c; }
  size_t write(const uint8_t *data, size_t n) { out.insert(out.end(), data, data + n); return n; }
  __attribute__((format(printf, 2, 3))) void printf(const char *format, ...) {
    va_list list;
    va_start(list, format);
    vfprintf(stderr, format, list);
    va_end(list);
  }
};
extern FakeSerial Serial, Serial2;

struct IPAddress { IPAddress(int, int, int, int) {} };
