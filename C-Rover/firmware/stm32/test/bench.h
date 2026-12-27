/* A PC in place of the Discovery board: serial ports at their real pace, two I2C buses, and models of the gyro
 * and the distance sensors that insist on being set up the way the real ones do. The firmware's whole main loop
 * runs on it. Also used by the rover's simulator. */
#ifndef BENCH_H
#define BENCH_H

#include "board.h"
#include "rover.h"

typedef struct {                        /* VL53L1X */
    bool     fitted;
    bool     mute;                      /* powered, but answers nothing */
    bool     blind;                     /* answers, but never finishes a measurement */
    uint16_t mm;
    uint8_t  status;                    /* as in register 0x89; 9 is a good measurement */
    bool     powered, ready;
    uint8_t  address;
    uint64_t powered_at, next;          /* us */
    uint8_t  reg[0x100];
} tof_model_t;

typedef struct {                        /* MPU-6050 */
    bool     fitted, mute, deaf;        /* deaf: loses what is written to its settings */
    double   turn_rate;                 /* rad/s */
    uint64_t next;
    uint8_t  reg[0x80];
} gyro_model_t;

typedef struct {
    bool     running, write, ok;
    uint8_t  address, length;
    uint16_t reg;
    uint8_t *data;
    uint64_t end;
} wire_job_t;

typedef struct { uint8_t byte[4096]; unsigned in, out; uint64_t next; } queue_t;

typedef struct {
    rover_t      rover;
    uint64_t     us;
    tof_model_t  tof[TOF_COUNT];
    gyro_model_t gyro;
    wire_job_t   job[BUS_COUNT];
    bool         stuck[BUS_COUNT];      /* transfers never end, not even afterwards, until i2c_reset() */
    unsigned     fail_one_in;           /* motor noise: this share of the transfers goes wrong, at random */
    uint32_t     luck;
    unsigned     resets[BUS_COUNT], clashes;
    queue_t      to_board[PORT_COUNT], from_board[PORT_COUNT];     /* on the wire */
    uint8_t      sent[PORT_COUNT][4096];                           /* arrived at the other end */
    unsigned     sent_length[PORT_COUNT], refused;                 /* lines that did not fit into the 256 byte buffer */
    bool         emergency;
    int          floor[FLOOR_COUNT];    /* 1 floor, 0 none, -1 nothing connected; right, middle, left */
    bool         charging;              /* the eyes' capacitors */
    uint8_t      empty;                 /* one bit each */
    uint16_t     eye_us[EYES];          /* what they take to discharge above the floor in the middle, right to left */
    uint64_t     let_go;
    uint16_t     battery_mv;
    int16_t      left, right;
    leds_t       leds;
    uint64_t     fed;
    unsigned     longest_unfed;         /* us */
} bench_t;

void bench_init(bench_t *b);                                       /* everything fitted, still, nothing in the way */
void bench_restart(bench_t *b);                                    /* the board's reset button */
void bench_type(bench_t *b, port_t port, const void *bytes, unsigned count);
void bench_run(bench_t *b, unsigned ms);

#endif
