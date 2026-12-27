/* The whole firmware on a PC: main loop, sensors, serial lines (bench.c stands in for the board). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "bench.h"

#ifndef FIRST_ONLY
#define FIRST_ONLY 0                        /* 1: one failure is enough to know (mutate.py) */
#endif
static int checks, failures;
static const char *current;
#define CHECK(condition) do { checks++; if (!(condition)) { failures++; \
    printf("FAIL %s, line %d: %s\n", current, __LINE__, #condition); \
    if (FIRST_ONLY) exit(1); } } while (0)

static bench_t b;
static struct { int gyros, ranges, statuses; int turn_rate; int mm[TOF_COUNT]; int status[7]; int radio_ranges; int floors; int floor[FLOOR_COUNT]; int eyes; int eye[EYES]; } heard;
static bool sticks;                         /* the controller is on */
static int throttle, mode;

/* Reads the lines that arrived as the Pi and the radio bridge would. */
static void listen(void)
{
    for (int port = 0; port < PORT_COUNT; port++) {
        static char line[PORT_COUNT][128];
        static unsigned length[PORT_COUNT];
        for (unsigned i = 0; i < b.sent_length[port]; i++) {
            char c = (char)b.sent[port][i];
            if (c != '\n') { line[port][length[port]++ % 127] = c; continue; }
            line[port][length[port] % 127] = 0;
            length[port] = 0;
            char *star = strchr(line[port], '*');
            CHECK(star && strtoul(star + 1, NULL, 16) == crc16(line[port], (unsigned)(star - line[port])));
            unsigned n;
            int v[8];
            if (sscanf(line[port], "G,%u,%d*", &n, v) == 2) {
                CHECK(port == PORT_PI);
                heard.gyros++;
                heard.turn_rate = v[0];
            } else if (sscanf(line[port], "D,%u,%d,%d,%d,%d,%d*", &n, v, v + 1, v + 2, v + 3, v + 4) == 6) {
                if (port == PORT_RADIO) { heard.radio_ranges++; continue; }
                heard.ranges++;
                memcpy(heard.mm, v, sizeof heard.mm);
            } else if (sscanf(line[port], "S,%u,%d,%d,%d,%d,%d,%d*", &n, v, v + 1, v + 2, v + 3, v + 4, v + 5) == 7) {
                if (port == PORT_PI) { heard.statuses++; memcpy(heard.status, v, sizeof heard.status); }
            } else if (sscanf(line[port], "F,%u,%d,%d,%d*", &n, v, v + 1, v + 2) == 4) {
                CHECK(port == PORT_PI);
                heard.floors++;
                memcpy(heard.floor, v, sizeof heard.floor);
            } else if (sscanf(line[port], "L,%u,%d,%d,%d,%d,%d,%d,%d,%d*", &n, v, v + 1, v + 2, v + 3, v + 4, v + 5, v + 6, v + 7) == 9) {
                CHECK(port == PORT_PI);
                heard.eyes++;
                memcpy(heard.eye, v, sizeof heard.eye);
            } else CHECK(!"a line that nobody knows");
        }
    }
}

static void run(unsigned ms)
{
    memset(&heard, 0, sizeof heard);
    for (unsigned t = 0; t < ms; t += 20) {
        if (sticks) {
            static uint16_t sequence;
            char body[64], text[80];
            snprintf(body, sizeof body, "K,%u,0,%d,0,0,%d,0", sequence++, throttle, 2 | mode << 3);
            int n = snprintf(text, sizeof text, "%s*%04X\n", body, crc16(body, (unsigned)strlen(body)));
            bench_type(&b, PORT_RADIO, text, (unsigned)n);
        }
        bench_run(&b, 20);
        listen();
    }
}

static void fresh(const char *name)
{
    current = name;
    sticks = false;
    throttle = mode = 0;
    bench_init(&b);
    for (int i = 0; i < TOF_COUNT; i++) { b.tof[i].mm = (uint16_t)(300 + 100 * i); b.tof[i].status = 9; }
    run(1500);
}

static bool all_right(void)
{
    for (int i = 0; i < TOF_COUNT; i++) if (heard.mm[i] != 300 + 100 * i) return false;
    return true;
}

static void test_start(void)
{
    current = "start";
    bench_init(&b);
    for (int i = 0; i < TOF_COUNT; i++) { b.tof[i].mm = (uint16_t)(300 + 100 * i); b.tof[i].status = 9; }
    sticks = false;
    run(100);
    CHECK(heard.gyros == 0);
    for (int i = 0; i < TOF_COUNT; i++) CHECK(heard.mm[i] == RANGE_UNKNOWN);
    run(900);
    CHECK(heard.gyros > 0 && all_right());                          /* each distance from its own sensor */
    CHECK(b.clashes == 0 && b.resets[BUS_GYRO] == 0 && b.resets[BUS_TOF] == 0);
    for (int i = 0; i < TOF_COUNT; i++) CHECK(b.tof[i].address == TOF_FIRST + i);
    run(10000);
    CHECK(abs(heard.gyros - 500) < 5 && abs(heard.ranges - 200) < 3 && heard.statuses == 100 && heard.radio_ranges == 100);
    CHECK(b.refused == 0 && b.longest_unfed <= 6000);
    CHECK(heard.status[6 - 1] == 12000);
    b.emergency = true;                                             /* everything at its longest */
    b.battery_mv = 12600;
    b.gyro.turn_rate = -8.7;
    b.rover.drive.status_sequence = b.rover.gyro_sequence = b.rover.ranges_sequence = 60000;
    for (int i = 0; i < TOF_COUNT; i++) b.tof[i].status = 4;
    run(5000);
    CHECK(b.refused == 0 && heard.mm[2] == RANGE_CLEAR && heard.status[0] == STATE_EMERGENCY);
}

static void test_values(void)
{
    fresh("turn rate");
    static const double rate[] = { 0, 0.5, -0.5, 1.234, -3, 8 };
    for (int i = 0; i < 6; i++) {
        b.gyro.turn_rate = rate[i];
        run(100);
        CHECK(abs(heard.turn_rate - (int)(rate[i] * 1000)) <= 1);
    }
    b.gyro.turn_rate = 100;                                         /* beyond its range: the largest, not the wrong sign */
    run(100);
    CHECK(heard.turn_rate > 8500);

    fresh("what the range status means");
    static const struct { uint8_t status; int mm; } meaning[] = {
        { 9, 500 }, { 6, 500 }, { 8, 0 }, { 4, RANGE_CLEAR }, { 5, RANGE_CLEAR }, { 7, RANGE_CLEAR },
        { 1, RANGE_UNKNOWN }, { 13, RANGE_UNKNOWN }, { 0, RANGE_UNKNOWN }, { 19, RANGE_UNKNOWN } };
    for (unsigned i = 0; i < sizeof meaning / sizeof *meaning; i++) {
        b.tof[2].status = meaning[i].status;
        run(400);
        CHECK(heard.mm[2] == meaning[i].mm);
        CHECK(heard.mm[1] == 400 && heard.mm[3] == 600);
    }
    b.tof[2].status = 9;
    b.tof[2].mm = 20000;
    run(200);
    CHECK(heard.mm[2] == RANGE_CLEAR);
    b.tof[2].mm = 0;
    run(200);
    CHECK(heard.mm[2] == 0);
}

static void test_timing(void)
{
    fresh("a distance reaches the Pi in time");
    int worst = 0;
    for (int trial = 0; trial < 40; trial++) {
        b.tof[3].mm = (uint16_t)(1000 + trial);
        int waited = 0;
        do { run(20); waited += 20; } while (heard.mm[3] != 1000 + trial && waited < 1000);
        if (waited > worst) worst = waited;
        run(20 * (unsigned)(trial % 7));
    }
    CHECK(worst <= 140);
}

static void test_sensor_faults(void)
{
    for (int i = 0; i < TOF_COUNT; i++) {
        fresh("one distance sensor missing");
        b.tof[i].fitted = false;
        run(200);
        CHECK(heard.mm[i] == RANGE_UNKNOWN);
        for (int k = 0; k < TOF_COUNT; k++) CHECK(k == i || heard.mm[k] == 300 + 100 * k);
        run(5000);
        CHECK(heard.gyros > 240 && b.longest_unfed <= 6000);
        b.tof[i].fitted = true;                                     /* plugged back in */
        run(2000);
        CHECK(all_right() && b.clashes == 0);
    }
    fresh("a sensor that answers but never measures");
    b.tof[1].blind = true;
    run(300);
    CHECK(heard.mm[1] == RANGE_UNKNOWN && heard.mm[0] == 300);
    b.tof[1].blind = false;
    run(2000);
    CHECK(all_right());

    fresh("a sensor loses its supply for a moment");
    tof_power(4, false);
    tof_power(4, true);                                             /* back at the common address, not set up */
    run(200);
    CHECK(heard.mm[4] == RANGE_UNKNOWN);
    run(2000);
    CHECK(all_right() && b.clashes == 0);

    fresh("the cable to the bumper gets stuck");
    b.stuck[BUS_TOF] = true;
    run(200);
    for (int i = 0; i < TOF_COUNT; i++) CHECK(heard.mm[i] == RANGE_UNKNOWN);
    run(3000);
    CHECK(abs(heard.gyros - 150) < 4 && b.longest_unfed <= 6000);   /* the gyro does not notice, nor do the motors */
    b.stuck[BUS_TOF] = false;
    run(2500);
    CHECK(all_right() && b.clashes == 0);

    static const unsigned one_in[] = { 100, 50, 30 };
    for (unsigned i = 0; i < 3; i++) {
        fresh("some transfers go wrong");
        b.fail_one_in = one_in[i];
        for (int k = 0; k < 100; k++) {
            run(100);
            CHECK(all_right() && heard.gyros >= 4);
        }
        CHECK(b.resets[BUS_TOF] > 20);
    }
    for (unsigned i = 0; i < 40; i++) {                             /* and while everything is being set up */
        fresh("some transfers go wrong during start-up");
        b.luck = i;
        b.fail_one_in = 10;
        b.gyro.turn_rate = 1;
        bench_restart(&b);
        run(20 + 40 * i);                                           /* quiet again somewhere on the way */
        b.fail_one_in = 0;
        run(2500);
        run(100);
        CHECK(all_right() && heard.gyros >= 4 && heard.turn_rate == 1000 && b.clashes == 0);
        for (int k = 0; k < TOF_COUNT; k++) CHECK(!memcmp(b.tof[k].reg + 0x6C, "\0\0\x89\xBC", 4));       /* 50 ms */
    }

    fresh("the gyro is missing");
    b.gyro.fitted = false;
    run(100);
    run(3000);
    CHECK(heard.gyros == 0 && all_right());
    b.gyro.fitted = true;
    b.gyro.turn_rate = 1;
    run(1500);
    CHECK(heard.gyros > 0 && heard.turn_rate == 1000);

    fresh("the gyro did not take its settings");
    b.gyro.turn_rate = 1;
    b.gyro.deaf = true;
    bench_restart(&b);
    run(1000);
    CHECK(heard.gyros == 0);                                        /* it would report in other units */
    b.gyro.deaf = false;
    run(1500);
    CHECK(heard.gyros > 0 && heard.turn_rate == 1000);

    fresh("the gyro falls asleep after a dip in its supply");
    b.gyro.turn_rate = 1;
    run(100);
    memset(b.gyro.reg, 0, sizeof b.gyro.reg);
    b.gyro.reg[0x6B] = 0x40;
    run(100);
    run(500);
    CHECK(heard.gyros == 0);                                        /* silence, not an endless old number */
    run(1500);
    CHECK(heard.gyros > 0 && heard.turn_rate == 1000);

    fresh("the board restarts");
    bench_restart(&b);
    run(1500);
    CHECK(all_right() && heard.gyros > 0 && b.clashes == 0);

    current = "nothing connected at all";
    bench_init(&b);
    b.gyro.fitted = false;
    for (int i = 0; i < TOF_COUNT; i++) b.tof[i].fitted = false;
    sticks = true;
    run(1000);
    throttle = 1000;
    run(1000);
    CHECK(b.left == 1000 && b.right == 1000 && b.longest_unfed <= 6000);        /* driving by hand needs no sensor */
}

static void test_assisted(void)
{
    fresh("assisted mode uses the three that look ahead");
    sticks = true;
    run(1000);
    mode = MODE_ASSIST;
    throttle = 1000;
    run(600);
    CHECK(b.left == 1000 && heard.status[0] == STATE_ASSISTED);
    for (int i = 0; i < TOF_COUNT; i++) {
        bool ahead = i >= 1 && i <= 3;
        b.tof[i].mm = FRONT_LIMIT_MM - 1;
        run(400);
        CHECK(b.left == (ahead ? 0 : 1000));
        b.tof[i].mm = FRONT_LIMIT_MM;
        run(600);
        CHECK(b.left == 1000);
        b.tof[i].mute = true;                                       /* not knowing is as good as blocked */
        run(400);
        CHECK(b.left == (ahead ? 0 : 1000));
        b.tof[i].mute = false;
        run(2000);
        CHECK(b.left == 1000);
    }
    CHECK(b.leds.link && !b.leds.stopped);
}

static void test_floor(void)
{
    fresh("the floor ends");
    sticks = true;
    run(1000);
    CHECK(heard.floors >= 19 && heard.floor[0] == 1 && heard.floor[1] == 1 && heard.floor[2] == 1);
    for (int place = 0; place < FLOOR_COUNT; place++) {
        mode = MODE_ASSIST;
        throttle = 1000;
        run(600);
        CHECK(b.left == 1000);
        b.floor[place] = 0;
        run(20);
        CHECK(b.left == 0 && b.right == 0);                         /* at once, not down the ramp */
        CHECK(heard.floor[place] == 0 && heard.floors >= 1);
        run(500);
        CHECK(b.left == 0 && heard.status[0] == STATE_ASSISTED);
        throttle = -500;
        run(400);
        CHECK(b.left < 0 && b.right < 0);                           /* backwards is the way out */
        mode = MODE_MANUAL;
        throttle = 1000;
        run(600);
        CHECK(b.left == 1000);                                      /* whoever drives in MANUAL has to see it */
        mode = MODE_ASSIST;
        run(20);
        CHECK(b.left == 0);
        b.floor[place] = 1;
        run(600);
        CHECK(b.left == 1000);
    }
    throttle = 0;
    run(300);

    fresh("a gap in the boards is no stairs");
    sticks = true;
    run(1000);
    mode = MODE_ASSIST;
    throttle = 1000;
    run(600);
    for (int gap = 0; gap < 20; gap++) {
        b.floor[1] = 0;
        bench_run(&b, 4);
        listen();
        b.floor[1] = 1;
        run(40);
        CHECK(b.left == 1000);
    }
    CHECK(b.left == 1000);

    fresh("floor sensors that are not there");
    for (int i = 0; i < FLOOR_COUNT; i++) b.floor[i] = -1;
    bench_restart(&b);
    sticks = true;
    mode = MODE_MANUAL;
    throttle = 0;
    run(1000);
    mode = MODE_ASSIST;
    throttle = 1000;
    run(1000);
    CHECK(b.left == 1000 && heard.floor[0] == -1 && heard.floor[1] == -1 && heard.floor[2] == -1);
    b.floor[2] = 1;                                                 /* seen for a moment only: still nothing to rely on */
    run(100);
    b.floor[2] = 0;
    run(100);
    CHECK(b.left == 1000 && heard.floor[2] == -1);
    b.floor[2] = 1;
    run(400);
    CHECK(heard.floor[2] == 1);
    b.floor[2] = -1;                                                /* and then its wire breaks */
    run(100);
    CHECK(b.left == 0 && heard.floor[2] == 0);
}

static bool near(int value, int wanted) { return value > wanted - 260 && value < wanted + 260; }     /* a round of the model takes 250 us */

static void test_eyes(void)
{
    fresh("how dark the floor is");
    run(1000);
    CHECK(heard.eyes >= 35 && heard.eyes <= 51);
    for (int i = 0; i < EYES; i++) CHECK(near(heard.eye[i], 600));
    for (int line = 0; line < EYES; line++) {                       /* a strip of tape under one after the other */
        b.eye_us[line] = 2300;
        run(60);
        for (int i = 0; i < EYES; i++) CHECK(near(heard.eye[i], i == line ? 2300 : 600));
        CHECK(heard.floor[1] == 1);
        b.eye_us[line] = 600;
    }
    for (int i = 0; i < EYES; i++) b.eye_us[i] = 2500;              /* a line across is still a floor */
    run(200);
    CHECK(heard.floor[1] == 1 && !floor_drop(&b.rover.floor));
    for (int i = 0; i < EYES; i++) b.eye_us[i] = i == 7 ? 600 : 60000;      /* half of it over an edge */
    run(200);
    CHECK(heard.floor[1] == 1 && heard.eye[0] == EYES_DARK && near(heard.eye[7], 600));
    b.floor[1] = 0;
    run(200);
    CHECK(heard.floor[1] == 0);
    for (int i = 0; i < EYES; i++) CHECK(heard.eye[i] == EYES_DARK);

    fresh("a line sensor that is not there says nothing");
    b.floor[1] = -1;
    bench_restart(&b);
    run(1000);
    CHECK(heard.eyes == 0 && heard.floors > 15);
    CHECK(b.refused == 0);
}

static void test_wrap(void)
{
    fresh("millisecond counter wraps after 49 days");
    b.us = (uint64_t)UINT32_MAX * 1000 - 1500000;
    for (unsigned i = 0; i < PORT_COUNT; i++) b.from_board[i].next = b.to_board[i].next = b.us;
    b.gyro.next = b.us;
    b.fed = b.us;
    b.longest_unfed = 0;
    for (int i = 0; i < TOF_COUNT; i++) b.tof[i].next = b.us;
    bench_restart(&b);
    run(1200);
    CHECK(all_right() && heard.gyros > 0);
    run(2000);
    for (int i = 0; i < EYES; i++) CHECK(near(heard.eye[i], 600));
    CHECK(board_ms() < 5000 && all_right() && heard.gyros > 95 && b.resets[BUS_TOF] == 0);
}

int main(void)
{
    test_start(); test_values(); test_timing(); test_sensor_faults(); test_assisted(); test_floor(); test_eyes(); test_wrap();
    printf("whole firmware: %d checks, %d failed\n", checks, failures);
    return failures != 0;
}
