/* From voltages and contacts to a stick packet. No hardware in here; test/ runs it on a PC. */
#pragma once
#include <stdint.h>
#include <string.h>

#include "radio.h"

/* bits of StickPacket.switches and .buttons (C-Rover/docs/kumanda.md) */
enum { SPEED_SLOW, SPEED_MEDIUM, SPEED_FAST };
enum { MODE_MANUAL, MODE_ASSIST, MODE_AUTO };
const uint8_t SWITCH_LIGHT = 1 << 2, SWITCH_TANK = 1 << 5, SWITCH_AUTO = 1 << 6, SWITCH_STOP = 1 << 7;
const uint8_t BUTTON_LEFT = 1, BUTTON_HAZARD = 2, BUTTON_HORN = 4, BUTTON_RIGHT = 8;

struct Raw {                            // as read from the pins
  uint16_t axis[4];                     // mV: left x, left y, right x, right y
  bool     expanders;                   // both PCF8574 answered
  uint8_t  switches, buttons;           // their pins; a closed contact reads 0
  bool     stop;                        // the red button is pressed
};

enum Fault { FAULT_NONE, FAULT_UNCALIBRATED, FAULT_STICK, FAULT_SWITCHES };

/* What a stick gives at its ends and at rest. Written by the calibration in the menu. */
struct Calibration {
  uint16_t low[4], centre[4], high[4];

  bool good() const {
    for (int i = 0; i < 4; i++)
      if (centre[i] < low[i] + 300 || high[i] < centre[i] + 300 || high[i] > 3300) return false;
    return true;
  }
  int16_t value(int i, uint16_t mv) const {
    int32_t span = mv < centre[i] ? centre[i] - low[i] : high[i] - centre[i];
    int32_t v = ((int32_t)mv - centre[i]) * 1000 / span;
    return (int16_t)(v > 1000 ? 1000 : v < -1000 ? -1000 : v);
  }
  /* A cut wire or a loose plug reads far outside of what the stick ever gave. */
  bool plausible(int i, uint16_t mv) const { return mv + 250 >= low[i] && mv <= high[i] + 250; }
};

/* Moves on only after the same reading three times in a row. */
class Settled {
 public:
  uint8_t update(uint8_t now) {
    if (now != candidate_) { candidate_ = now; times_ = 0; }
    if (times_ < 3 && ++times_ == 3) value_ = now;
    return value_;
  }
 private:
  uint8_t value_ = 0xFF, candidate_ = 0xFF, times_ = 0;
};

class Inputs {
 public:
  Calibration calibration = {};
  bool        calibrating = false;      // the sticks are being moved about: nothing of it may drive the rover
  Fault       fault = FAULT_NONE;

  /* Every 10 ms. */
  void update(const Raw &raw) {
    fault = FAULT_NONE;
    if (raw.expanders) {
      misses_ = 0;
      switches_ = switches_settled_.update(raw.switches);
      buttons_ = buttons_settled_.update(raw.buttons);
    } else if (misses_ < 10) misses_++;
    if (misses_ >= 10) fault = FAULT_SWITCHES;
    if (!calibration.good()) fault = FAULT_UNCALIBRATED;
    else
      for (int i = 0; i < 4; i++) {
        /* one odd reading is noise, a tenth of a second of them is a broken wire */
        odd_[i] = calibration.plausible(i, raw.axis[i]) ? 0 : odd_[i] < 10 ? odd_[i] + 1 : 10;
        if (odd_[i] >= 10) fault = FAULT_STICK;
        if (!odd_[i]) axis_[i] = calibration.value(i, raw.axis[i]);
      }
    stop_ = raw.stop;
  }

  /* STOP goes out with every fault too: the rover then stands still and waits for a sound controller. */
  void fill(StickPacket &p) const {
    bool hold = fault != FAULT_NONE || calibrating;
    p.kind = 'K';
    for (int i = 0; i < 4; i++) p.axis[i] = hold ? 0 : axis_[i];
    p.switches = (uint8_t)(speed() | mode() << 3 | (closed(2) ? SWITCH_LIGHT : 0) | (closed(5) ? SWITCH_TANK : 0) |
                           (closed(6) && !hold ? SWITCH_AUTO : 0) | (stop_ || hold ? SWITCH_STOP : 0));
    p.buttons = (uint8_t)(~buttons_ & 0x0F);
  }

  uint8_t speed() const { return closed(0) ? SPEED_SLOW : closed(1) ? SPEED_FAST : SPEED_MEDIUM; }      // ON-OFF-ON
  uint8_t mode() const { return closed(3) ? MODE_MANUAL : closed(4) ? MODE_AUTO : MODE_ASSIST; }
  bool    stop() const { return stop_; }

 private:
  bool closed(int pin) const { return !(switches_ >> pin & 1); }
  Settled switches_settled_, buttons_settled_;
  uint8_t switches_ = 0xFF, buttons_ = 0xFF, misses_ = 0, odd_[4] = {};
  int16_t axis_[4] = {};
  bool    stop_ = false;
};

/* The menu knob: call at every change of its two contacts. Four changes make one click; a bouncing contact goes
 * back and forth and comes to nothing. */
class Knob {
 public:
  void contacts(bool a, bool b) {
    static const int8_t moved[16] = { 0, -1, 1, 0, 1, 0, 0, -1, -1, 0, 0, 1, 0, 1, -1, 0 };
    last_ = (uint8_t)((last_ << 2 | a << 1 | b) & 15);
    quarter_ = (int8_t)(quarter_ + moved[last_]);
    if (a && b) {                       // at rest
      if (quarter_ >= 3) __atomic_fetch_add(&clicks_, 1, __ATOMIC_RELAXED);
      if (quarter_ <= -3) __atomic_fetch_add(&clicks_, -1, __ATOMIC_RELAXED);
      quarter_ = 0;
    }
  }
  int take() { return __atomic_exchange_n(&clicks_, 0, __ATOMIC_RELAXED); }      // while an interrupt may be counting
 private:
  uint8_t      last_ = 3;
  int8_t       quarter_ = 0;
  int          clicks_ = 0;
};
