/* The STM32's real driving logic (rc-car-stm32-fpga, C-Rover/firmware/stm32/logic) as a library for sim/stm32.py. */
#include <stdlib.h>

#include "drive.h"

typedef struct { drive_t drive; uint32_t now; char sent[4096]; unsigned length; } board_t;

board_t *board_new(void)
{
    board_t *b = calloc(1, sizeof *b);
    drive_init(&b->drive, 0);
    return b;
}

void board_free(board_t *b) { free(b); }

void board_controller(board_t *b, const char *line)
{
    while (*line) drive_radio_byte(&b->drive, (uint8_t)*line++, b->now);
}

/* Passes `ms` milliseconds as board/main.c does; the bytes from the Pi arrive at the pace of 115200 baud. */
void board_run(board_t *b, const uint8_t *bytes, unsigned count, unsigned ms, bool emergency)
{
    sensors_t sensors = { .emergency = emergency };
    unsigned used = 0;
    b->length = 0;
    for (unsigned i = 1; i <= ms; i++) {
        b->now++;
        for (; used < count && (used < i * 11 || i == ms); used++) drive_pi_byte(&b->drive, bytes[used], b->now);
        if (b->now % 5 == 0) drive_step(&b->drive, &sensors, b->now);
        if (b->now % 100 == 0) b->length += drive_status(&b->drive, b->sent + b->length);
    }
}

const char *board_sent(board_t *b) { return b->sent; }
unsigned board_sent_length(board_t *b) { return b->length; }
int board_state(board_t *b) { return b->drive.out.state; }
int board_left(board_t *b) { return b->drive.out.left; }
int board_right(board_t *b) { return b->drive.out.right; }
