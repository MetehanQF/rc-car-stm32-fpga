/* A 320 x 240 picture in memory and what is needed to draw on it. The same code fills the TFT and the test's PNG. */
#pragma once
#include <math.h>
#include <stdint.h>
#include <string.h>

#include "font.h"

constexpr uint16_t rgb(uint8_t r, uint8_t g, uint8_t b) { return (uint16_t)((r & 0xF8) << 8 | (g & 0xFC) << 3 | b >> 3); }

struct Picture {
  static const int WIDTH = 320, HEIGHT = 240;
  uint16_t *pixel;                      // WIDTH * HEIGHT, RGB565

  void box(int x, int y, int w, int h, uint16_t colour) {
    int x1 = x + w > WIDTH ? WIDTH : x + w, y1 = y + h > HEIGHT ? HEIGHT : y + h;
    for (int j = y < 0 ? 0 : y; j < y1; j++)
      for (int i = x < 0 ? 0 : x; i < x1; i++) pixel[j * WIDTH + i] = colour;
  }

  /* A ring segment around (cx, cy); degrees count to the right from straight up. */
  void wedge(int cx, int cy, float inner, float outer, float from, float to, uint16_t colour) {
    float a0 = from * 0.0174533f, a1 = to * 0.0174533f;
    int r = (int)outer + 1;
    for (int y = cy - r < 0 ? 0 : cy - r; y <= cy && y < HEIGHT; y++)
      for (int x = cx - r < 0 ? 0 : cx - r; x <= cx + r && x < WIDTH; x++) {
        float dx = (float)(x - cx), dy = (float)(cy - y), d2 = dx * dx + dy * dy;
        if (d2 < inner * inner || d2 > outer * outer) continue;
        float a = atan2f(dx, dy);
        if (a >= a0 && a < a1) pixel[y * WIDTH + x] = colour;
      }
  }

  static const Glyph *glyph(const Font &f, uint16_t code) {
    for (int i = 0; i < f.count; i++) if (f.glyph[i].code == code) return &f.glyph[i];
    return nullptr;
  }
  static uint16_t next(const char *&s) {                  // UTF-8, two bytes at most: enough for Turkish
    uint8_t c = (uint8_t)*s++;
    if (c < 0x80 || !*s) return c;
    return (uint16_t)((c & 0x1F) << 6 | ((uint8_t)*s++ & 0x3F));
  }
  static int width(const Font &f, const char *s) {
    int w = 0;
    while (*s) if (const Glyph *g = glyph(f, next(s))) w += g->advance;
    return w;
  }

  /* align: -1 left of x begins, 0 centred, 1 ends at x; y is the top of the capital letters' line. */
  void text(int x, int y, const char *s, const Font &f, uint16_t colour, int align = -1) {
    if (align >= 0) x -= align ? width(f, s) : width(f, s) / 2;
    while (*s) {
      const Glyph *g = glyph(f, next(s));
      if (!g) continue;
      for (int j = 0; j < g->height; j++)
        for (int i = 0; i < g->width; i++) {
          int n = j * g->width + i, cover = f.data[g->data + n / 2] >> (n & 1 ? 0 : 4) & 15;
          int px = x + g->x + i, py = y + g->y + j;
          if (cover && px >= 0 && px < WIDTH && py >= 0 && py < HEIGHT) mix(pixel[py * WIDTH + px], colour, cover);
        }
      x += g->advance;
    }
  }

  static void mix(uint16_t &under, uint16_t over, int cover) {
    int r = (under >> 11) * (15 - cover) + (over >> 11) * cover, g = (under >> 5 & 63) * (15 - cover) + (over >> 5 & 63) * cover,
        b = (under & 31) * (15 - cover) + (over & 31) * cover;
    under = (uint16_t)(r / 15 << 11 | g / 15 << 5 | b / 15);
  }
};
