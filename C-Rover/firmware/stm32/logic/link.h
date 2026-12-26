/* Lines from the radio bridge and the Raspberry Pi: framing, checksum, fields, and whether the sender
 * is still there. No hardware in here; test/ runs it on a PC. */
#ifndef LINK_H
#define LINK_H

#include <stdbool.h>
#include <stdint.h>

#define LINK_LOST_MS 300        /* no valid packet for this long: the sender is gone */
#define LINE_MAX_LEN 64
#define LINE_SPACE   (LINE_MAX_LEN + 1)     /* a whole line with its newline */

/* ---- line assembly ---- */
typedef struct {
    char    text[LINE_MAX_LEN + 1];
    uint8_t length;
    bool    listening;          /* false until the first newline, so a half line at power-up is never used */
    bool    bad;                /* something in this line was wrong: drop all of it */
} line_t;

/* Feeds one byte; true when `text` holds a complete line. A zero byte marks a reception error. */
bool line_feed(line_t *line, uint8_t byte);

/* ---- packets: <letter>,<sequence>,<fields>*<crc16, 4 hex digits> ---- */
enum { MODE_MANUAL, MODE_ASSIST, MODE_AUTO };

typedef struct {
    int16_t left_x, left_y, right_x, right_y;       /* -1000..1000, up and right positive */
    uint8_t speed;                                  /* 0 slow, 1 medium, 2 fast */
    uint8_t mode;
    bool    light, tank, auto_switch, stop;
    uint8_t buttons;                                /* bit 0 left signal, 1 hazards, 2 horn, 3 right signal */
} remote_t;                                         /* K: the handheld controller */

typedef struct { int16_t throttle, steering; uint8_t speed; } phone_t;     /* T: the phone page */
typedef struct { int16_t left, right; } pi_t;                              /* P: the autonomy on the Pi */

/* Writes <letter>,<number>,...*<crc>\n and returns the length (no zero byte at the end). */
unsigned write_line(char *text, char letter, const int32_t *field, unsigned count);

uint16_t crc16(const char *text, unsigned length);  /* CRC-16/CCITT-FALSE; "123456789" gives 0x29B1 */
bool parse_remote(const char *line, uint16_t *sequence, remote_t *out);
bool parse_phone(const char *line, uint16_t *sequence, phone_t *out);
bool parse_pi(const char *line, uint16_t *sequence, pi_t *out);

/* ---- is the sender alive ---- */
typedef struct {
    bool     alive;
    bool     primed;            /* while lost: a first packet has set the starting sequence number */
    uint16_t sequence;
    uint32_t heard;             /* time of the last accepted packet */
} source_t;

/* True when the packet counts. The number must move forward, so a stuck bridge repeating its last line
 * is silence. After a loss the numbering may start anywhere (the sender may have been switched off and
 * on), but one packet only sets the start; the next one has to advance from it. */
bool source_accept(source_t *source, uint16_t sequence, uint32_t now);
void source_check(source_t *source, uint32_t now);

#endif
