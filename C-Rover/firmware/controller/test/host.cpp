/* The controller's logic as a library for test.py. */
#include "../controller/app.h"

extern "C" {
App *app_new() { return new App; }
void app_free(App *a) { delete a; }
void app_input(App *a, const uint16_t *axis, bool expanders, int switches, int buttons, bool stop, uint32_t now) {
  Raw raw = { { axis[0], axis[1], axis[2], axis[3] }, expanders, (uint8_t)switches, (uint8_t)buttons, stop };
  a->input(raw, now);
}
void app_report(App *a, const uint8_t *data, int rssi, uint32_t now) { ReportPacket r; memcpy(&r, data, sizeof r); a->report(r, rssi, now); }
void app_battery(App *a, int mv) { a->battery((uint16_t)mv); }
void app_turned(App *a, int n) { a->turned(n); }
void app_pressed(App *a) { a->pressed(); }
int app_packet(App *a, uint8_t *data) { StickPacket p; a->packet(p); memcpy(data, &p, sizeof p); return sizeof p; }
int app_outputs(App *a, uint8_t *light, uint32_t now) {
  Outputs o;
  a->outputs(o, now);
  memcpy(light, o.light, 24);
  return o.left_motor | o.right_motor << 1 | o.buzzer << 2;
}
void app_draw(App *a, uint16_t *pixel, uint32_t now) { Picture p = { pixel }; a->draw(p, now); }
void app_calibrate(App *a, const uint16_t *v) { memcpy(&a->settings.calibration, v, 24); }
void app_calibration(App *a, uint16_t *v) { memcpy(v, &a->settings.calibration, 24); }
int app_settings(App *a) { int s = a->settings.brightness | a->settings.vibration << 8 | a->settings.sound << 9 | a->save << 10; a->save = false; return s; }
int report_size() { return sizeof(ReportPacket); }

int knob(const uint8_t *contacts, int n) { Knob k; for (int i = 0; i < n; i++) k.contacts(contacts[i] & 2, contacts[i] & 1); return k.take(); }
}
