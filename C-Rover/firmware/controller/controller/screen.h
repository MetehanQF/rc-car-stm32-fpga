/* The picture on the 2.8 inch screen: who drives and why not, what the front sensors see, the two batteries. */
#pragma once

namespace look {
const uint16_t BLACK = rgb(11, 10, 16), PANEL = rgb(31, 27, 44), TEXT = rgb(238, 235, 247), SOFT = rgb(165, 159, 186),
               GREEN = rgb(74, 222, 128), YELLOW = rgb(251, 191, 36), RED = rgb(248, 113, 113), ACCENT = rgb(167, 139, 250);
}

inline void App::draw(Picture &p, uint32_t now) const {
  p.box(0, 0, 320, 240, look::BLACK);
  if (page_ == DRIVE) drawDrive(p, now);
  else drawMenu(p);
}

inline void App::drawDrive(Picture &p, uint32_t now) const {
  using namespace look;
  char s[40];
  static const char *const MODES[] = { "MANUEL", "YARDIMLI", "OTONOM" };
  static const char *const SPEEDS[] = { "YAVAŞ", "ORTA", "HIZLI" };

  /* top: mode, signal, batteries */
  p.box(0, 0, 320, 28, PANEL);
  p.text(8, 8, MODES[inputs_.mode()], MIDDLE, TEXT);
  int bars = !linked_ ? 0 : rssi_ > -60 ? 4 : rssi_ > -70 ? 3 : rssi_ > -80 ? 2 : 1;
  for (int i = 0; i < 4; i++) p.box(126 + 6 * i, 18 - 3 * i, 4, 4 + 3 * i, i < bars ? (bars == 1 ? YELLOW : GREEN) : rgb(70, 64, 92));
  bool rover = linked_ && report_.stm32 && report_.battery;
  if (rover) {
    snprintf(s, sizeof s, "Araç %d,%d V", report_.battery / 1000, report_.battery / 100 % 10);
    p.text(238, 9, s, SMALL, report_.battery < ROVER_LOW ? RED : SOFT, 1);
  }
  if (cell_ > 0) {
    snprintf(s, sizeof s, "Pil %d,%d V", (int)cell_ / 1000, (int)cell_ / 100 % 10);
    p.text(314, 9, s, SMALL, cell_ < CELL_LOW ? RED : SOFT, 1);
  }

  /* bottom: speed, mixing, lamps */
  StickPacket k;
  inputs_.fill(k);
  p.box(0, 212, 320, 28, PANEL);
  snprintf(s, sizeof s, "Hız: %s", SPEEDS[inputs_.speed()]);
  p.text(8, 221, s, SMALL, TEXT);
  p.text(160, 221, k.switches & SWITCH_TANK ? "Tank" : "Araba", SMALL, TEXT, 0);
  p.text(312, 221, k.switches & SWITCH_LIGHT ? "Far açık" : "Far kapalı", SMALL, k.switches & SWITCH_LIGHT ? YELLOW : SOFT, 1);

  /* middle: a message when something keeps the rover from driving, otherwise what is ahead */
  const char *title = nullptr, *hint = "", *more = "";
  uint16_t tone = RED;
  if (inputs_.fault == FAULT_UNCALIBRATED) { title = "Çubuklar ayarsız"; hint = "Menü düğmesine bas,"; more = "Çubukları ayarla'yı seç."; tone = YELLOW; }
  else if (inputs_.fault == FAULT_STICK) { title = "Çubuk arızası"; hint = "Çubukların kablosuna bak."; more = "Araç durduruldu."; }
  else if (inputs_.fault == FAULT_SWITCHES) { title = "Anahtar arızası"; hint = "Anahtar kartları cevap vermiyor."; more = "Araç durduruldu."; }
  else if (!linked_) { title = "BAĞLANTI YOK"; hint = heard_ ? "Araç durdu." : "Araç aranıyor."; more = "Araç açık ve yakında mı?"; tone = heard_ ? RED : YELLOW; }
  else if (!report_.stm32) { title = "STM32 susuyor"; hint = "Araçtaki kartın beslemesine"; more = "ve kablosuna bak."; }
  else if (stop_ || report_.state == STOPPED) { title = "DURDU"; hint = stop_ ? "Sürmek için STOP'u bırak," : "Çubukları yarım saniye"; more = stop_ ? "çubukları ortada tut." : "ortada tut."; }
  else if (report_.state == EMERGENCY) { title = "ACİL STOP"; hint = "Araçtaki kırmızı düğmeyi"; more = "çevirip aç."; }
  else if (cell_ > 0 && cell_ < CELL_EMPTY && now % 4000 < 2000) { title = "PİL BİTİYOR"; hint = "Bitince araç durur."; }
  else if (report_.state == WAITING) {
    title = "Çubukları bırak"; hint = inputs_.mode() == MODE_MANUAL ? "Yarım saniye ortada tut." : "Açılışta MOD'u MANUEL yap,"; tone = YELLOW;
    more = inputs_.mode() == MODE_MANUAL ? "" : "çubukları ortada tut.";
  }
  if (title) {
    p.box(0, 28, 320, 4, tone);
    p.text(160, 88, title, LARGE, tone, 0);
    p.text(160, 134, hint, MIDDLE, TEXT, 0);
    p.text(160, 160, more, MIDDLE, TEXT, 0);
    return;
  }

  static const float EDGE[] = { 56, 38, 15, -15, -38, -56 };            // of the five sensors, from right to left
  const int CX = 160, CY = 206;
  for (int i = 0; i < 5; i++) {
    int mm = report_.range[i];
    float middle = (EDGE[i] + EDGE[i + 1]) / 2 * 0.0174533f;
    float reach = mm < 0 ? 0 : mm >= 1300 ? 150 : 34 + mm * 116.0f / 1300;
    uint16_t colour = mm < 0 ? RED : mm < CLOSE_MM ? RED : mm < NEAR_MM ? YELLOW : GREEN;
    p.wedge(CX, CY, 34, 150, EDGE[i + 1] + 1, EDGE[i] - 1, PANEL);
    if (mm >= 0 && mm < 1300) p.wedge(CX, CY, reach, reach + 7 > 150 ? 150 : reach + 7, EDGE[i + 1] + 1, EDGE[i] - 1, colour);
    if (mm < 0) snprintf(s, sizeof s, "?");
    else if (mm >= 1300) s[0] = 0;
    else snprintf(s, sizeof s, "%d", (mm + 5) / 10);
    float at = mm >= 0 && reach < 100 ? reach + 24 : 80;
    p.text(CX + (int)(sinf(middle) * at), CY - (int)(cosf(middle) * at) - 6, s, MIDDLE, mm < 0 ? RED : TEXT, 0);
  }
  p.box(CX - 11, CY - 22, 22, 26, ACCENT);
  static const char *const WHO[] = { "", "Sen sürüyorsun", "Yardımlı sürüş", "Araç kendi sürüyor", "Telefon sürüyor", "", "", "" };
  p.text(160, 40, WHO[report_.state & 7], MIDDLE, report_.state == AUTONOMOUS ? ACCENT : TEXT, 0);
  if (report_.state == MANUAL && inputs_.mode() == MODE_AUTO)
    p.text(160, 62, report_.pi ? "Otonom için kapaklı anahtarı kapatıp aç" : "Otonom program (Pi) bağlı değil", SMALL, SOFT, 0);
  if (report_.state == ASSISTED && (report_.range[1] < 0 || report_.range[2] < 0 || report_.range[3] < 0))
    p.text(160, 62, "Sensör bozuk: ileri gitmez", SMALL, RED, 0);
}

inline void App::drawMenu(Picture &p) const {
  using namespace look;
  char s[40];
  p.box(0, 0, 320, 28, PANEL);
  if (page_ == MENU) {
    p.text(12, 8, "Ayarlar", MIDDLE, TEXT);
    char light[24];
    snprintf(light, sizeof light, "%%%d", settings.brightness);
    const char *name[ROWS] = { "Çubukları ayarla", "Ekran parlaklığı", "Titreşim", "Ses", "Çık" };
    const char *value[ROWS] = { settings.calibration.good() ? "" : "gerekli", light, settings.vibration ? "açık" : "kapalı", settings.sound ? "açık" : "kapalı", "" };
    for (int i = 0; i < ROWS; i++) {
      int y = 38 + 38 * i;
      if (i == row_) p.box(6, y, 308, 34, ACCENT);
      p.text(16, y + 11, name[i], MIDDLE, i == row_ ? BLACK : TEXT);
      p.text(304, y + 11, value[i], MIDDLE, i == row_ ? BLACK : SOFT, 1);
    }
    return;
  }
  if (page_ == BRIGHTNESS) {
    p.text(12, 8, "Ekran parlaklığı", MIDDLE, TEXT);
    snprintf(s, sizeof s, "%%%d", settings.brightness);
    p.text(160, 80, s, LARGE, TEXT, 0);
    p.box(40, 124, 240, 14, PANEL);
    p.box(40, 124, 240 * settings.brightness / 100, 14, ACCENT);
    p.text(160, 170, "Çevir, sonra bas", MIDDLE, SOFT, 0);
    return;
  }
  p.text(12, 8, "Çubukları ayarla", MIDDLE, TEXT);
  if (page_ == CENTRE) {
    p.text(160, 80, "Çubuklara dokunma", LARGE, TEXT, 0);
    p.text(160, 126, "Ortada dururken düğmeye bas.", MIDDLE, SOFT, 0);
  } else {
    p.text(160, 48, "Çubukları kenarlarında gezdir", MIDDLE, TEXT, 0);
    for (int side = 0; side < 2; side++) {                              // how far each has been moved
      int cx = side ? 230 : 90, cy = 128;
      p.box(cx - 50, cy - 50, 100, 100, PANEL);
      int reach[4] = { draft_.centre[2 * side] - draft_.low[2 * side], draft_.high[2 * side] - draft_.centre[2 * side],
                       draft_.centre[2 * side + 1] - draft_.low[2 * side + 1], draft_.high[2 * side + 1] - draft_.centre[2 * side + 1] };
      for (int &r : reach) r = r > 1200 ? 48 : r / 25;
      p.box(cx - reach[0], cy - reach[3], reach[0] + reach[1] + 1, reach[2] + reach[3] + 1, draft_.good() ? GREEN : YELLOW);
    }
    p.text(160, 204, draft_.good() ? "Tamam olunca düğmeye bas" : "Bas: vazgeç", MIDDLE, SOFT, 0);
  }
  p.text(160, 226, "Bu sırada araç durur", SMALL, SOFT, 0);
}
