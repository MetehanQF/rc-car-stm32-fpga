/* The STM32's real program (C-Rover/firmware/stm32) with its model sensors, for sim/stm32.py. */
#include <stdlib.h>

#include "bench.h"

bench_t *board_new(void)
{
    bench_t *b = calloc(1, sizeof *b);
    bench_init(b);
    return b;
}

void board_free(bench_t *b) { free(b); }
void board_type(bench_t *b, int port, const uint8_t *bytes, unsigned count) { bench_type(b, (port_t)port, bytes, count); }
unsigned board_run(bench_t *b, unsigned ms) { bench_run(b, ms); return b->sent_length[PORT_PI]; }
const uint8_t *board_sent(bench_t *b) { return b->sent[PORT_PI]; }
void board_press(bench_t *b, bool emergency) { b->emergency = emergency; }
void board_battery(bench_t *b, int mv) { b->battery_mv = (uint16_t)mv; }
void board_turn_rate(bench_t *b, double rate) { b->gyro.turn_rate = rate; }

void board_distance(bench_t *b, int sensor, int mm)       /* negative: nothing within reach */
{
    b->tof[sensor].status = mm < 0 ? 4 : 9;
    b->tof[sensor].mm = (uint16_t)(mm < 0 ? 0 : mm);
}

void board_break(bench_t *b, int sensor, bool broken)     /* 0..4 a distance sensor, 5 the gyro */
{
    if (sensor < TOF_COUNT) b->tof[sensor].mute = broken;
    else b->gyro.mute = broken;
}

void board_floor(bench_t *b, int place, int there) { b->floor[place] = there; }

void board_eye(bench_t *b, int eye, int us) { b->eye_us[eye] = (uint16_t)us; }

int board_state(bench_t *b) { return b->rover.drive.out.state; }
int board_left(bench_t *b) { return b->left; }
int board_right(bench_t *b) { return b->right; }
