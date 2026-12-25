#include "sensing.h"

#include <string.h>

static bool due(uint32_t now, uint32_t when) { return (int32_t)(now - when) >= 0; }

static void begin(sensing_t *s, bus_t bus, uint8_t address, uint16_t reg, uint8_t length, bool write, uint32_t now)
{
    job_t *job = &s->job[bus];
    job->busy = true;
    job->started = now;
    i2c_begin(bus, address, reg, bus == BUS_TOF ? 2 : 1, job->data, length, write);
}

/* BUSY while the transfer runs. A failed or endless one leaves the bus free again. */
static transfer_t outcome(sensing_t *s, bus_t bus, uint32_t now)
{
    job_t *job = &s->job[bus];
    transfer_t state = i2c_state(bus);
    if (state == TRANSFER_BUSY && now - job->started < TRANSFER_MS) return TRANSFER_BUSY;
    job->busy = false;
    if (state == TRANSFER_DONE) return TRANSFER_DONE;
    i2c_reset(bus);
    return TRANSFER_FAILED;
}

/* --------------------------------------------------------------------- gyro
 * MPU-6050: 200 readings a second behind its 42 Hz low-pass filter, +-500 deg/s. */
enum { GYRO_RESET, GYRO_WAKE, GYRO_SETUP, GYRO_CHECK, GYRO_ENABLE, GYRO_READ };

static const uint8_t gyro_setup[] = { 4, 3, 0x08 };     /* registers 0x19..0x1B: 1 kHz / (1 + 4), filter, range */

static void gyro_begin(sensing_t *s, uint32_t now)
{
    uint8_t *data = s->job[BUS_GYRO].data;
    switch (s->gyro.step) {
    case GYRO_RESET:  data[0] = 0x80; begin(s, BUS_GYRO, GYRO_ADDRESS, 0x6B, 1, true, now); break;
    case GYRO_WAKE:   data[0] = 0x01; begin(s, BUS_GYRO, GYRO_ADDRESS, 0x6B, 1, true, now); break;
    case GYRO_SETUP:  memcpy(data, gyro_setup, sizeof gyro_setup);
                      begin(s, BUS_GYRO, GYRO_ADDRESS, 0x19, sizeof gyro_setup, true, now); break;
    case GYRO_CHECK:  begin(s, BUS_GYRO, GYRO_ADDRESS, 0x19, sizeof gyro_setup, false, now); break;
    case GYRO_ENABLE: data[0] = 0x01; begin(s, BUS_GYRO, GYRO_ADDRESS, 0x38, 1, true, now); break;
    default:          begin(s, BUS_GYRO, GYRO_ADDRESS, 0x3A, 15, false, now); break;  /* status, accelerometer, temperature, gyro */
    }
}

static void gyro_restart(gyro_t *g, uint32_t now)
{
    g->step = GYRO_RESET;
    g->wait_until = now + RETRY_MS;
    g->sum = 0;
    g->count = 0;
}

static void gyro_poll(sensing_t *s, uint32_t now)
{
    gyro_t *g = &s->gyro;
    const uint8_t *data = s->job[BUS_GYRO].data;
    if (!s->job[BUS_GYRO].busy) {
        if (g->step == GYRO_READ && now - g->heard >= GYRO_QUIET_MS) gyro_restart(g, now);
        if (due(now, g->wait_until)) gyro_begin(s, now);
        return;
    }
    transfer_t result = outcome(s, BUS_GYRO, now);
    if (result == TRANSFER_BUSY) return;
    if (g->step == GYRO_READ) {                         /* one bad transfer is no reason to start over */
        g->wait_until = now + 2;
        /* Bit 0 of the status is set once per new reading. After a dip in its supply the chip is asleep and
         * would answer with the same numbers for ever; then the bit stays clear. */
        if (result == TRANSFER_DONE && (data[0] & 1)) {
            g->sum += (int16_t)(uint16_t)(data[13] << 8 | data[14]);
            g->count++;
            g->heard = now;
        }
        return;
    }
    if (result == TRANSFER_FAILED || (g->step == GYRO_CHECK && memcmp(data, gyro_setup, sizeof gyro_setup))) {
        gyro_restart(g, now);
        return;
    }
    g->wait_until = now + (g->step == GYRO_RESET ? 100 : 1);
    g->step++;
    g->heard = now;
}

bool sensing_turn_rate(sensing_t *s, uint32_t now, int32_t *turn_rate)
{
    gyro_t *g = &s->gyro;
    if (now - g->reported < GYRO_REPORT_MS || g->count == 0) return false;
    /* 65.5 steps per deg/s make 0.266463 mrad/s per step */
    *turn_rate = (int32_t)((int64_t)g->sum * 266463 / (1000000 * (int32_t)g->count));
    g->reported = now;
    g->sum = 0;
    g->count = 0;
    return true;
}

/* ----------------------------------------------------------- distance sensors
 * VL53L1X, in the order of ST's Ultra Lite Driver (STSW-IMG009): short distance mode, which copes best with
 * daylight, 33 ms per measurement, one every 50 ms. */
enum { TOF_OFF, TOF_BOOT, TOF_RENAME, TOF_DEFAULTS, TOF_TRIAL, TOF_TRIAL_READY, TOF_TRIAL_CLEAR, TOF_TRIAL_STOP, TOF_TUNE,
       TOF_CLOCK, TOF_PERIOD, TOF_START, TOF_READY, TOF_READ, TOF_CLEAR };

/* ST's default configuration, registers 0x2D..0x87 (Copyright (c) 2018 STMicroelectronics, BSD-3-Clause, see
 * NOTICE). Changed: 0x2E and 0x2F say that the wires on the sensor's side of the board are pulled up to 2.8 V. */
static const uint8_t tof_defaults[91] = {
    0x00, 0x01, 0x01, 0x01, 0x02, 0x00, 0x02, 0x08, 0x00, 0x08, 0x10, 0x01, 0x01, 0x00, 0x00, 0x00, 0x00, 0xFF, 0x00, 0x0F,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x0B, 0x00, 0x00, 0x02, 0x0A, 0x21, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x00, 0xC8,
    0x00, 0x00, 0x38, 0xFF, 0x01, 0x00, 0x08, 0x00, 0x00, 0x01, 0xCC, 0x0F, 0x01, 0xF1, 0x0D, 0x01, 0x68, 0x00, 0x80, 0x08,
    0xB8, 0x00, 0x00, 0x00, 0x00, 0x0F, 0x89, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x0F, 0x0D, 0x0E, 0x0E, 0x00,
    0x00, 0x02, 0xC7, 0xFF, 0x9B, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00,
};
static const struct { uint8_t reg, length; uint16_t value; } tuning[] = {
    { 0x08, 1, 0x09 }, { 0x0B, 1, 0x00 },                                   /* temperature calibration from here on */
    { 0x4B, 1, 0x14 }, { 0x60, 1, 0x07 }, { 0x63, 1, 0x05 }, { 0x69, 1, 0x38 }, { 0x78, 2, 0x0705 }, { 0x7A, 2, 0x0606 },
    { 0x5E, 2, 0x00D6 }, { 0x61, 2, 0x006E },                               /* 33 ms */
};
#define TUNING_COUNT (sizeof tuning / sizeof *tuning)

static void tof_restart(tof_t *t, unsigned index, uint32_t now)
{
    tof_power(index, false);
    t->step = TOF_OFF;
    t->wait_until = now + RETRY_MS;
    t->range = RANGE_UNKNOWN;
}

/* Starts the transfer the sensor's step calls for; false when it has nothing to do yet. */
static bool tof_begin(sensing_t *s, unsigned index, uint32_t now)
{
    tof_t *t = &s->tof[index];
    uint8_t *data = s->job[BUS_TOF].data;
    uint8_t address = (uint8_t)(TOF_FIRST + index);
    if (!due(now, t->wait_until)) return false;
    if (t->step != TOF_OFF && now - t->heard >= TOF_QUIET_MS) {
        tof_restart(t, index, now);
        return false;
    }
    switch (t->step) {
    case TOF_OFF:
        for (unsigned i = 0; i < TOF_COUNT; i++)        /* only one at a time may answer to the common address */
            if (s->tof[i].step == TOF_BOOT || s->tof[i].step == TOF_RENAME) return false;
        tof_power(index, true);
        t->step = TOF_BOOT;
        t->errors = 0;
        t->tuning = 0;
        t->heard = now;
        t->wait_until = now + 3;
        return false;
    case TOF_BOOT:   begin(s, BUS_TOF, TOF_ADDRESS, 0xE5, 1, false, now); return true;
    case TOF_RENAME: data[0] = address; begin(s, BUS_TOF, TOF_ADDRESS, 0x01, 1, true, now); return true;
    case TOF_DEFAULTS:
        memcpy(data, tof_defaults, sizeof tof_defaults);
        begin(s, BUS_TOF, address, 0x2D, sizeof tof_defaults, true, now);
        return true;
    case TOF_TRIAL: case TOF_START: data[0] = 0x40; begin(s, BUS_TOF, address, 0x87, 1, true, now); return true;
    case TOF_TRIAL_STOP:            data[0] = 0x00; begin(s, BUS_TOF, address, 0x87, 1, true, now); return true;
    case TOF_TRIAL_READY: case TOF_READY: begin(s, BUS_TOF, address, 0x31, 1, false, now); return true;
    case TOF_TRIAL_CLEAR: case TOF_CLEAR: data[0] = 0x01; begin(s, BUS_TOF, address, 0x86, 1, true, now); return true;
    case TOF_TUNE:
        data[0] = (uint8_t)(tuning[t->tuning].length == 2 ? tuning[t->tuning].value >> 8 : tuning[t->tuning].value);
        data[1] = (uint8_t)tuning[t->tuning].value;
        begin(s, BUS_TOF, address, tuning[t->tuning].reg, tuning[t->tuning].length, true, now);
        return true;
    case TOF_CLOCK:  begin(s, BUS_TOF, address, 0xDE, 2, false, now); return true;
    case TOF_PERIOD: {
        uint32_t period = t->clock * 50U * 1075U / 1000U;                               /* 50 ms */
        for (unsigned i = 0; i < 4; i++) data[i] = (uint8_t)(period >> (24 - 8 * i));
        begin(s, BUS_TOF, address, 0x6C, 4, true, now);
        return true;
    }
    default:         begin(s, BUS_TOF, address, 0x89, 15, false, now); return true;     /* TOF_READ */
    }
}

/* What a measurement means for driving. ST's status codes: 9 good, 6 noisy, 8 too close to measure; 4, 5 and 7
 * say that no light, or only light from beyond its reach, came back. The rest are faults. */
static bool understand(const uint8_t *data, int16_t *range)
{
    uint16_t mm = (uint16_t)(data[13] << 8 | data[14]);
    switch (data[0] & 0x1F) {
    case 9: case 6:         *range = mm < RANGE_CLEAR ? (int16_t)mm : RANGE_CLEAR; return true;
    case 8:                 *range = 0; return true;
    case 4: case 5: case 7: *range = RANGE_CLEAR; return true;
    default:                return false;
    }
}

static void tof_done(tof_t *t, const uint8_t *data, uint32_t now)
{
    t->errors = 0;
    t->wait_until = now;
    switch (t->step) {
    case TOF_BOOT:
        if (!(data[0] & 1)) { t->wait_until = now + 1; return; }
        break;
    case TOF_TRIAL_READY:
    case TOF_READY:
        if (!(data[0] & 1)) { t->wait_until = now + 4; return; }
        break;
    case TOF_TUNE:
        if (++t->tuning < TUNING_COUNT) return;
        break;
    case TOF_CLOCK:
        t->clock = (uint16_t)((data[0] << 8 | data[1]) & 0x3FF);
        break;
    case TOF_READ:
        if (understand(data, &t->range)) t->measured = now;     /* otherwise the old one soon counts as unknown */
        break;                                          /* a fault code is still a sign of life */
    case TOF_CLEAR:
        t->step = TOF_READY;
        t->wait_until = now + 30;
        return;
    default: break;
    }
    t->step++;
    t->heard = now;                                     /* it got somewhere */
}

static void tof_poll(sensing_t *s, uint32_t now)
{
    if (s->job[BUS_TOF].busy) {
        tof_t *t = &s->tof[s->turn];
        transfer_t result = outcome(s, BUS_TOF, now);
        if (result == TRANSFER_BUSY) return;
        if (result == TRANSFER_DONE) tof_done(t, s->job[BUS_TOF].data, now);
        else if (++t->errors >= TOF_ERRORS) tof_restart(t, s->turn, now);
        else t->wait_until = now + 2;
        return;
    }
    for (unsigned i = 0; i < TOF_COUNT; i++) {
        s->turn = (uint8_t)((s->turn + 1) % TOF_COUNT);
        if (tof_begin(s, s->turn, now)) return;
    }
}

void sensing_ranges(const sensing_t *s, uint32_t now, int32_t range[TOF_COUNT])
{
    for (unsigned i = 0; i < TOF_COUNT; i++) {
        const tof_t *t = &s->tof[i];
        range[i] = t->range != RANGE_UNKNOWN && now - t->measured < TOF_FRESH_MS ? t->range : RANGE_UNKNOWN;
    }
}

bool sensing_front(const sensing_t *s, uint32_t now, uint16_t *front_mm)
{
    int32_t range[TOF_COUNT], nearest = RANGE_CLEAR;
    sensing_ranges(s, now, range);
    for (unsigned i = 1; i <= 3; i++) {
        if (range[i] == RANGE_UNKNOWN) return false;
        if (range[i] < nearest) nearest = range[i];
    }
    *front_mm = (uint16_t)nearest;
    return true;
}

/* ------------------------------------------------------------------------- */
void sensing_init(sensing_t *s, uint32_t now)
{
    memset(s, 0, sizeof *s);
    s->gyro.wait_until = s->gyro.reported = now;
    for (unsigned i = 0; i < TOF_COUNT; i++) {
        tof_restart(&s->tof[i], i, now);                /* also forgets addresses given before a restart of the board */
        s->tof[i].wait_until = now + 5;
    }
}

void sensing_poll(sensing_t *s, uint32_t now)
{
    gyro_poll(s, now);
    tof_poll(s, now);
}
