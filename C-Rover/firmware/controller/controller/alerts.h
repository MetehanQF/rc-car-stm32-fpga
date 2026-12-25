/* Light bar, vibration and buzzer: what happens when, as in the table of C-Rover/docs/kumanda.md. */
#pragma once
#include <stdint.h>

/* On and off times in ms, ended by 0. */
typedef const uint16_t *Beat;
static const uint16_t SHORT_ONCE[] = { 90, 0 }, SHORT_TWICE[] = { 90, 110, 90, 0 }, SHORT_THRICE[] = { 120, 120, 120, 120, 120, 0 },
                      LONG_ONCE[] = { 600, 0 };

class Player {
 public:
  void play(Beat beat, uint32_t now) { beat_ = beat; began_ = now; }
  bool on(uint32_t now) const {
    if (!beat_) return false;
    uint32_t past = now - began_;
    bool on = true;
    for (Beat b = beat_; *b; b++, on = !on) {
      if (past < *b) return on;
      past -= *b;
    }
    return false;
  }
 private:
  Beat     beat_ = nullptr;
  uint32_t began_ = 0;
};

/* Closer than NEAR it pulses, faster and faster, closer than CLOSE without a pause. */
const int16_t NEAR_MM = 400, CLOSE_MM = 200;
inline bool proximity(int16_t mm, uint32_t now) {
  if (mm < 0 || mm >= NEAR_MM) return false;
  if (mm < CLOSE_MM) return true;
  uint32_t period = 150 + (uint32_t)(mm - CLOSE_MM) * 3;        // 150..750 ms
  return now % period < 70;
}

struct Colour { uint8_t r, g, b; };
