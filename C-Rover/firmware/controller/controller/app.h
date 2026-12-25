/* The handheld controller as a whole: readings in, packets, lights, vibration, sound and picture out. The sketch
 * around it only moves these to and from the pins. No hardware in here; test/ runs it on a PC. */
#pragma once
#include <stdio.h>

#include "alerts.h"
#include "input.h"
#include "picture.h"

const uint32_t LINK_LOST_MS = 500;      // the rover reports ten times a second
const uint16_t CELL_LOW = 3400, CELL_EMPTY = 3200, ROVER_LOW = 10200;      // mV
const int      RANGE_BROKEN = -1, RANGE_CLEAR = 9999;

enum State { WAITING, MANUAL, ASSISTED, AUTONOMOUS, PHONE, STOPPED, NO_LINK, EMERGENCY };      // stm32/logic/drive.h

struct Settings {                       // kept over switching off
  Calibration calibration;
  uint8_t     brightness;               // percent
  bool        vibration, sound;
};

struct Outputs {
  Colour light[8];
  bool   left_motor, right_motor, buzzer;
};

class App {
 public:
  Settings settings = { {}, 80, true, true };
  bool     save = false;                // the settings changed: store them, then clear this

  /* ---- what comes in ---- */
  void input(const Raw &raw, uint32_t now) {            // every 10 ms
    inputs_.calibration = settings.calibration;
    inputs_.calibrating = page_ == CENTRE || page_ == ROUND;
    inputs_.update(raw);
    bool stop = inputs_.stop();
    if (stop && !stop_) { vibrate(LONG_ONCE, now); beep(LONG_ONCE, now); }
    stop_ = stop;
    if (page_ == CENTRE || page_ == ROUND) calibrate(raw);

    bool linked = heard_ && now - heard_ < LINK_LOST_MS;
    if (linked && !linked_) { vibrate(SHORT_ONCE, now); beep(SHORT_ONCE, now); linked_since_ = now; }
    if (!linked && linked_) { vibrate(SHORT_THRICE, now); beep(SHORT_TWICE, now); }
    linked_ = linked;
  }
  void report(const ReportPacket &r, int rssi, uint32_t now) { report_ = r; rssi_ = rssi; heard_ = now ? now : 1; }
  void battery(uint16_t mv) {                           // now and then; the mean of many, as the radio makes it dip
    cell_ = cell_ ? cell_ + (float)(mv - cell_) / 16 : mv;
  }
  void turned(int clicks) {
    if (page_ == MENU) row_ = (row_ + clicks % ROWS + ROWS) % ROWS;
    else if (page_ == BRIGHTNESS && clicks) {
      int b = settings.brightness + 10 * clicks;
      settings.brightness = (uint8_t)(b < 10 ? 10 : b > 100 ? 100 : b);
    }
  }
  void pressed() {
    switch (page_) {
      case DRIVE: page_ = MENU; row_ = 0; break;
      case MENU:
        if (row_ == 0) { page_ = CENTRE; samples_ = 0; for (uint32_t &s : sum_) s = 0; }
        if (row_ == 1) page_ = BRIGHTNESS;
        if (row_ == 2) { settings.vibration = !settings.vibration; save = true; }
        if (row_ == 3) { settings.sound = !settings.sound; save = true; }
        if (row_ == 4) page_ = DRIVE;
        break;
      case CENTRE:
        if (samples_ < 20) break;
        for (int i = 0; i < 4; i++) draft_.low[i] = draft_.centre[i] = draft_.high[i] = (uint16_t)(sum_[i] / samples_);
        page_ = ROUND;
        break;
      case ROUND:
        if (!draft_.good()) { page_ = MENU; break; }    // not moved all the way: keep the old one
        settings.calibration = draft_;
        save = true;
        page_ = DRIVE;
        break;
      case BRIGHTNESS: page_ = MENU; save = true; break;
    }
  }

  /* ---- what goes out ---- */
  void packet(StickPacket &p) { inputs_.fill(p); p.sequence = ++sequence_; }           // 50 times a second

  void outputs(Outputs &o, uint32_t now) const {
    int16_t near = nearest();
    bool blink = now % 500 < 250, danger = linked_ && report_.stm32 && proximity(near, now) && !stop_;
    bool vibrating = vibration_.on(now), beeping = sound_.on(now);
    StickPacket p;
    inputs_.fill(p);
    bool left = p.buttons & (BUTTON_LEFT | BUTTON_HAZARD), right = p.buttons & (BUTTON_RIGHT | BUTTON_HAZARD);
    o.left_motor = o.right_motor = settings.vibration && (vibrating || danger);
    o.buzzer = settings.sound && (beeping || (danger && near < CLOSE_MM && now % 160 < 80) || (p.buttons & BUTTON_HORN) ||
                                  ((left || right) && now % 500 < 12));

    const Colour RED = { 255, 0, 0 }, ORANGE = { 255, 90, 0 }, YELLOW = { 255, 170, 0 }, OFF = { 0, 0, 0 };
    Colour all = OFF;
    if (!linked_) {
      if (heard_) all = blink ? RED : OFF;
    } else if (stop_) all = RED;
    else if (report_.stm32 && near >= 0 && near < CLOSE_MM) all = RED;
    else if (report_.stm32 && near >= 0 && near < NEAR_MM) all = ORANGE;
    else if (cell_ > 0 && cell_ < CELL_LOW) {
      uint32_t phase = now % 3000;                      // slow breathing
      uint32_t level = phase < 1500 ? phase : 3000 - phase;
      all = { (uint8_t)(255 * level / 1500), (uint8_t)(90 * level / 1500), 0 };
    } else if (now - linked_since_ < 1000) all = { 0, 255, 0 };
    else all = inputs_.mode() == MODE_AUTO ? Colour{ 160, 0, 255 } : inputs_.mode() == MODE_ASSIST ? Colour{ 0, 200, 255 } : Colour{ 200, 200, 200 };
    for (int i = 0; i < 8; i++) {
      Colour c = all;
      if (!linked_ && !heard_) c = (now / 90) % 12 == (uint32_t)i ? Colour{ 0, 60, 255 } : OFF;        // looking for the rover
      if ((i < 3 && left) || (i > 4 && right)) c = blink ? YELLOW : OFF;
      o.light[i] = { (uint8_t)(c.r / 5), (uint8_t)(c.g / 5), (uint8_t)(c.b / 5) };                      // 20 %: enough, and 0.1 A
    }
  }

  void draw(Picture &p, uint32_t now) const;            // screen.h

 private:
  enum Page { DRIVE, MENU, CENTRE, ROUND, BRIGHTNESS };
  static const int ROWS = 5;

  void vibrate(Beat b, uint32_t now) { vibration_.play(b, now); }
  void beep(Beat b, uint32_t now) { sound_.play(b, now); }
  int16_t nearest() const {                             // of the three that look ahead
    int16_t n = RANGE_CLEAR;
    for (int i = 1; i <= 3; i++) if (report_.range[i] >= 0 && report_.range[i] < n) n = report_.range[i];
    return n;
  }
  void calibrate(const Raw &raw) {
    for (int i = 0; i < 4; i++) {
      if (page_ == CENTRE) sum_[i] += raw.axis[i];
      else {
        if (raw.axis[i] < draft_.low[i]) draft_.low[i] = raw.axis[i];
        if (raw.axis[i] > draft_.high[i]) draft_.high[i] = raw.axis[i];
      }
    }
    if (page_ == CENTRE && ++samples_ == 100) {         // only the last second counts
      samples_ = 50;
      for (uint32_t &s : sum_) s /= 2;
    }
  }
  void drawDrive(Picture &p, uint32_t now) const;
  void drawMenu(Picture &p) const;

  Inputs       inputs_;
  Player       vibration_, sound_;
  ReportPacket report_ = {};
  uint32_t     heard_ = 0, linked_since_ = 0;
  int          rssi_ = -100;
  bool         linked_ = false, stop_ = false;
  float        cell_ = 0;
  uint16_t     sequence_ = 0;
  Page         page_ = DRIVE;
  int          row_ = 0;
  uint32_t     sum_[4] = {};
  int          samples_ = 0;
  Calibration  draft_ = {};
};

#include "screen.h"
