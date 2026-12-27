#include "link.h"

#include <stddef.h>

bool line_feed(line_t *line, uint8_t byte)
{
    if (byte == '\n') {
        bool complete = line->listening && !line->bad && line->length > 0;
        line->text[line->length] = '\0';
        line->length = 0;
        line->listening = true;
        line->bad = false;
        return complete;
    }
    if (byte < ' ' || byte > '~' || line->length >= LINE_MAX_LEN)
        line->bad = true;
    else
        line->text[line->length++] = (char)byte;
    return false;
}

uint16_t crc16(const char *text, unsigned length)
{
    uint16_t crc = 0xFFFF;
    while (length--) {
        crc ^= (uint16_t)((uint8_t)*text++ << 8);
        for (int bit = 0; bit < 8; bit++)
            crc = (uint16_t)((crc & 0x8000) ? (crc << 1) ^ 0x1021 : crc << 1);
    }
    return crc;
}

static char *put_number(char *p, int32_t v)
{
    char digits[10];
    int n = 0;
    if (v < 0) { *p++ = '-'; v = -v; }
    do { digits[n++] = (char)('0' + v % 10); v /= 10; } while (v);
    while (n) *p++ = digits[--n];
    return p;
}

unsigned write_line(char *text, char letter, const int32_t *field, unsigned count)
{
    char *p = text;
    *p++ = letter;
    while (count--) {
        *p++ = ',';
        p = put_number(p, *field++);
    }
    uint16_t crc = crc16(text, (unsigned)(p - text));
    *p++ = '*';
    for (int shift = 12; shift >= 0; shift -= 4) *p++ = "0123456789ABCDEF"[(crc >> shift) & 15];
    *p++ = '\n';
    return (unsigned)(p - text);
}

static int hex_digit(char c)
{
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

/* Reads "<letter>,<n>,<n>...*<crc>" with exactly `count` numbers. Anything else in the line rejects it. */
static bool read_fields(const char *line, char letter, int32_t *value, int count)
{
    const char *p = line;
    if (*p++ != letter) return false;
    for (int i = 0; i < count; i++) {
        if (*p++ != ',') return false;
        bool negative = *p == '-';
        if (negative) p++;
        int32_t number = 0;
        int digits = 0;
        for (; *p >= '0' && *p <= '9'; p++) {
            if (++digits > 5) return false;
            number = number * 10 + (*p - '0');
        }
        if (digits == 0) return false;
        value[i] = negative ? -number : number;
    }
    if (*p != '*') return false;
    uint16_t expected = crc16(line, (unsigned)(p - line)), given = 0;
    p++;
    for (int i = 0; i < 4; i++) {
        int digit = hex_digit(*p++);
        if (digit < 0) return false;
        given = (uint16_t)(given << 4 | digit);
    }
    return *p == '\0' && given == expected;
}

static bool within(int32_t value, int32_t low, int32_t high)
{
    return value >= low && value <= high;
}

bool parse_remote(const char *line, uint16_t *sequence, remote_t *out)
{
    int32_t v[7];
    if (!read_fields(line, 'K', v, 7) || !within(v[0], 0, 65535)) return false;
    for (int i = 1; i <= 4; i++)
        if (!within(v[i], -1000, 1000)) return false;
    if (!within(v[5], 0, 255) || !within(v[6], 0, 15)) return false;
    uint8_t speed = v[5] & 3, mode = (v[5] >> 3) & 3;
    if (speed > 2 || mode > MODE_AUTO) return false;
    *sequence = (uint16_t)v[0];
    *out = (remote_t){
        .left_x = (int16_t)v[1], .left_y = (int16_t)v[2], .right_x = (int16_t)v[3], .right_y = (int16_t)v[4],
        .speed = speed, .light = v[5] & 0x04, .mode = mode, .tank = v[5] & 0x20,
        .auto_switch = v[5] & 0x40, .stop = v[5] & 0x80, .buttons = (uint8_t)v[6],
    };
    return true;
}

bool parse_phone(const char *line, uint16_t *sequence, phone_t *out)
{
    int32_t v[4];
    if (!read_fields(line, 'T', v, 4) || !within(v[0], 0, 65535) || !within(v[1], -1000, 1000) ||
        !within(v[2], -1000, 1000) || !within(v[3], 0, 2)) return false;
    *sequence = (uint16_t)v[0];
    *out = (phone_t){ (int16_t)v[1], (int16_t)v[2], (uint8_t)v[3] };
    return true;
}

bool parse_pi(const char *line, uint16_t *sequence, pi_t *out)
{
    int32_t v[3];
    if (!read_fields(line, 'P', v, 3) || !within(v[0], 0, 65535) || !within(v[1], -1000, 1000) ||
        !within(v[2], -1000, 1000)) return false;
    *sequence = (uint16_t)v[0];
    *out = (pi_t){ (int16_t)v[1], (int16_t)v[2] };
    return true;
}

bool source_accept(source_t *source, uint16_t sequence, uint32_t now)
{
    uint16_t ahead = (uint16_t)(sequence - source->sequence);
    bool advanced = ahead != 0 && ahead < 0x8000;           /* half the range, so 65535 -> 0 still counts */
    if (!source->alive && !(source->primed && advanced)) {
        source->primed = true;
        source->sequence = sequence;
        return false;
    }
    if (!advanced) return false;
    source->sequence = sequence;
    source->heard = now;
    source->alive = true;
    return true;
}

void source_check(source_t *source, uint32_t now)
{
    if (source->alive && now - source->heard >= LINK_LOST_MS) {
        source->alive = false;
        source->primed = false;
    }
}
