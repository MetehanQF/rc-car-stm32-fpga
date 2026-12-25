/* Reads the gyro (GY-87) and the five distance sensors (VL53L1X) over I2C. Every call returns at once: a
 * transfer is started, and looked at again on a later pass, so a dead sensor or a stuck wire never holds up
 * the motors. A sensor that stops answering is switched off and started again, on its own, for as long as it
 * takes; until then it counts as unknown, never as "nothing in the way".
 * No hardware in here; test/ runs it on a PC against model sensors. */
#ifndef SENSING_H
#define SENSING_H

#include <stdbool.h>
#include <stdint.h>

#define TOF_COUNT       5       /* from right to left: -45, -30, 0, 30, 45 degrees */
#define RANGE_UNKNOWN   (-1)
#define RANGE_CLEAR     9999    /* the sensor works and sees nothing within its reach (about 1.3 m) */

#define GYRO_REPORT_MS  20      /* one averaged reading each */
#define GYRO_QUIET_MS   50      /* nothing new for this long: start it again */
#define TOF_FRESH_MS    120     /* a distance older than this is not used; one is measured every 50 ms */
#define TOF_QUIET_MS    250     /* no measurement for this long: start the sensor again */
#define TOF_ERRORS      3       /* failed transfers in a row before that */
#define TRANSFER_MS     25      /* the longest one takes about 9 ms */
#define RETRY_MS        1000    /* between attempts to start a sensor */

#define GYRO_ADDRESS    0x68
#define TOF_ADDRESS     0x29    /* all of them after power-up; each is then given its own */
#define TOF_FIRST       0x30

typedef enum { BUS_GYRO, BUS_TOF, BUS_COUNT } bus_t;
typedef enum { TRANSFER_BUSY, TRANSFER_DONE, TRANSFER_FAILED } transfer_t;

/* ---- what the board provides ---- */
/* Starts reading or writing `length` bytes at a register whose number is 1 or 2 bytes long. `data` stays
 * untouched by us until i2c_state() is no longer BUSY. */
void i2c_begin(bus_t bus, uint8_t address, uint16_t reg, uint8_t reg_size, uint8_t *data, uint8_t length, bool write);
transfer_t i2c_state(bus_t bus);
void i2c_reset(bus_t bus);                          /* gives up the transfer and frees the wires */
void tof_power(unsigned index, bool on);            /* the sensor's XSHUT wire */

/* ---- */
typedef struct {
    bool     busy;
    uint32_t started;
    uint8_t  data[91];
} job_t;

typedef struct {
    uint8_t  step;
    uint32_t wait_until;
    uint32_t heard;             /* last new reading, or the start of the current attempt */
    int32_t  sum;
    uint16_t count;
    uint32_t reported;
} gyro_t;

typedef struct {
    uint8_t  step, tuning, errors;
    uint16_t clock;             /* of the sensor's own oscillator; its pause between measurements depends on it */
    uint32_t wait_until;
    uint32_t heard;             /* last measurement, or the start of the current attempt */
    int16_t  range;
    uint32_t measured;          /* when `range` was */
} tof_t;

typedef struct {
    job_t   job[BUS_COUNT];
    gyro_t  gyro;
    tof_t   tof[TOF_COUNT];
    uint8_t turn;               /* the sensor whose transfer is running */
} sensing_t;

void sensing_init(sensing_t *s, uint32_t now);
void sensing_poll(sensing_t *s, uint32_t now);                      /* as often as possible */

/* True every GYRO_REPORT_MS while the gyro works: the mean since the last time, in mrad/s, to the left positive. */
bool sensing_turn_rate(sensing_t *s, uint32_t now, int32_t *turn_rate);
void sensing_ranges(const sensing_t *s, uint32_t now, int32_t range[TOF_COUNT]);    /* mm, or one of the two above */
/* The nearest of the three that look ahead; false when one of them is not working. */
bool sensing_front(const sensing_t *s, uint32_t now, uint16_t *front_mm);

#endif
