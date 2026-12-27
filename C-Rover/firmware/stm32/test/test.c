/* The driving rules, run on a PC: make test. Every rule of C-Rover/docs/kumanda.md has a test, and at the
 * end a long random run checks the promises that must hold whatever happens. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "drive.h"

#ifndef FIRST_ONLY
#define FIRST_ONLY 0                        /* 1: one failure is enough to know (mutate.py) */
#endif
static int checks, failures;
static const char *current;
#define CHECK(condition) do { checks++; if (!(condition)) { failures++; \
    printf("FAIL %s, line %d: %s\n", current, __LINE__, #condition); \
    if (FIRST_ONLY) exit(1); } } while (0)

/* ------------------------------------------------------- a rover with its senders */
static drive_t d;
static uint32_t now;                        /* what the rover's clock says */
static uint32_t tick;                       /* the senders' own clock */
static output_t out;
static sensors_t sensors;
static struct { bool on; uint16_t sequence; remote_t p; } key;     /* handheld controller, 50 Hz */
static struct { bool on; uint16_t sequence; phone_t p; } phone;    /* phone page, 20 Hz */
static struct { bool on; uint16_t sequence; pi_t p; } pi;          /* Raspberry Pi, 50 Hz */

static void send(void (*to)(drive_t *, uint8_t, uint32_t), const char *body)
{
    char text[128];
    snprintf(text, sizeof text, "%s*%04X\n", body, crc16(body, (unsigned)strlen(body)));
    for (const char *c = text; *c; c++) to(&d, (uint8_t)*c, now);
}

static void send_key(uint16_t sequence)
{
    char body[96];
    const remote_t *r = &key.p;
    int switches = r->speed | r->light << 2 | r->mode << 3 | r->tank << 5 | r->auto_switch << 6 | r->stop << 7;
    snprintf(body, sizeof body, "K,%u,%d,%d,%d,%d,%d,%d", sequence, r->left_x, r->left_y, r->right_x, r->right_y,
             switches, r->buttons);
    send(drive_radio_byte, body);
}

static void step(void)
{
    char body[96];
    now += 5;
    tick += 5;
    if (key.on && tick % 20 == 0) send_key(key.sequence++);
    if (phone.on && tick % 50 == 0) {
        snprintf(body, sizeof body, "T,%u,%d,%d,%d", phone.sequence++, phone.p.throttle, phone.p.steering, phone.p.speed);
        send(drive_radio_byte, body);
    }
    if (pi.on && tick % 20 == 0) {
        snprintf(body, sizeof body, "P,%u,%d,%d", pi.sequence++, pi.p.left, pi.p.right);
        send(drive_pi_byte, body);
    }
    out = drive_step(&d, &sensors, now);
}

static void run(uint32_t ms) { for (uint32_t end = now + ms; now != end;) step(); }

static void fresh(const char *name)
{
    current = name;
    memset(&key, 0, sizeof key);
    memset(&phone, 0, sizeof phone);
    memset(&pi, 0, sizeof pi);
    memset(&sensors, 0, sizeof sensors);
    now = 1000;
    tick = 0;
    drive_init(&d, now);
    memset(&out, 0, sizeof out);
}

static void ready(const char *name)         /* controller on, fast, sticks let go long enough */
{
    fresh(name);
    key.on = true;
    key.p.speed = 2;
    run(700);
    CHECK(out.state == STATE_MANUAL);
}

static bool still(void) { return out.left == 0 && out.right == 0; }

static void autonomous(const char *name)
{
    ready(name);
    pi.on = true;
    pi.p = (pi_t){ 400, 500 };
    key.p.mode = MODE_AUTO;
    run(200);
    CHECK(out.state == STATE_MANUAL && still());                    /* the mode alone starts nothing */
    key.p.auto_switch = true;
    run(400);
    CHECK(out.state == STATE_AUTONOMOUS && out.left == 400 && out.right == 500);
}

/* ------------------------------------------------------------------------- lines */
static void test_lines(void)
{
    fresh("lines");
    uint16_t sequence;
    remote_t r;
    CHECK(crc16("123456789", 9) == 0x29B1);
    struct { const char *body; bool good; } cases[] = {
        { "K,1,0,0,0,0,0,0", true }, { "K,65535,-1000,1000,-1000,1000,242,15", true },
        { "K,65536,0,0,0,0,0,0", false }, { "K,-1,0,0,0,0,0,0", false }, { "K,1,1001,0,0,0,0,0", false },
        { "K,1,0,0,0,-1001,0,0", false }, { "K,1,0,0,0,0,256,0", false }, { "K,1,0,0,0,0,3,0", false },
        { "K,1,0,0,0,0,24,0", false }, { "K,1,0,0,0,0,0,16", false }, { "K,1,0,0,0,0,0", false },
        { "K,1,0,0,0,0,0,0,0", false }, { "K,1,,0,0,0,0,0", false }, { "K,1, 5,0,0,0,0,0", false },
        { "K,1,--5,0,0,0,0,0", false }, { "K,1,100000,0,0,0,0,0", false }, { "T,1,0,0,0", false }, { "", false },
    };
    for (unsigned i = 0; i < sizeof cases / sizeof *cases; i++) {
        char text[96];
        snprintf(text, sizeof text, "%s*%04X", cases[i].body, crc16(cases[i].body, (unsigned)strlen(cases[i].body)));
        if (parse_remote(text, &sequence, &r) != cases[i].good) printf("  %s\n", cases[i].body);
        CHECK(parse_remote(text, &sequence, &r) == cases[i].good);
        text[strlen(text) - 1] ^= 1;
        CHECK(!parse_remote(text, &sequence, &r));
    }
    CHECK(!parse_remote("K,1,0,0,0,0,0,0", &sequence, &r));
    CHECK(!parse_remote("K,1,0,0,0,0,0,0*", &sequence, &r));
    char longer[96];
    snprintf(longer, sizeof longer, "K,1,0,0,0,0,0,0*%04X0", crc16("K,1,0,0,0,0,0,0", 15));
    CHECK(!parse_remote(longer, &sequence, &r));

    /* every single flipped bit must be noticed */
    char good[96];
    const char *body = "K,1234,-10,250,0,999,66,5";
    snprintf(good, sizeof good, "%s*%04X", body, crc16(body, (unsigned)strlen(body)));
    CHECK(parse_remote(good, &sequence, &r) && sequence == 1234 && r.left_y == 250 && r.right_y == 999 &&
          r.speed == 2 && r.auto_switch && !r.stop && !r.tank && r.mode == MODE_MANUAL && r.buttons == 5);
    for (unsigned i = 0; i < strlen(good) * 8; i++) {
        char broken[96];
        strcpy(broken, good);
        broken[i / 8] = (char)(broken[i / 8] ^ (1 << i % 8));
        CHECK(!parse_remote(broken, &sequence, &r));
    }

    line_t line = { 0 };
    int complete = 0;
    for (const char *c = "alf a line\n\nwhole\n"; *c; c++) complete += line_feed(&line, (uint8_t)*c);
    CHECK(complete == 1 && !strcmp(line.text, "whole"));            /* the half line and the empty one are dropped */
    complete = 0;
    for (int i = 0; i < 500; i++) complete += line_feed(&line, 'x');
    complete += line_feed(&line, '\n');
    CHECK(complete == 0);
    for (int length = LINE_MAX_LEN - 1; length <= LINE_MAX_LEN + 1; length++) {
        for (int i = 0; i < length; i++) line_feed(&line, 'x');
        CHECK(line.length <= LINE_MAX_LEN);
        CHECK(line_feed(&line, '\n') == (length <= LINE_MAX_LEN));
    }
    const uint8_t noisy[] = { 'a', 0, 'b', '\n', 'c', '\n' };
    for (unsigned i = 0; i < sizeof noisy; i++) complete += line_feed(&line, noisy[i]);
    CHECK(complete == 1 && !strcmp(line.text, "c"));
}

static void test_numbers(void)              /* as written in kumanda.md; the other tests use the names */
{
    current = "numbers from the document";
    CHECK(LINK_LOST_MS == 300 && STOP_RAMP_MS == 150 && REST_MS == 500 && PHONE_AFTER_MS == 1000);
    CHECK(STICK_TAKEOVER == 200 && FRONT_LIMIT_MM == 200);
}

static void test_sequence(void)
{
    ready("sequence numbers");
    key.sequence = 65530;                                           /* a jump forward by less than half: fine */
    d.remote_source.sequence = 65529;
    key.p.left_y = 1000;
    run(1000);                                                      /* across 65535 -> 0 */
    CHECK(out.left == FULL && out.state == STATE_MANUAL);

    /* the bridge hangs and repeats its last line for ever */
    key.on = false;
    uint16_t last = (uint16_t)(key.sequence - 1);
    for (int i = 0; i < 400; i++) { send_key(last); step(); }
    CHECK(still() && out.state == STATE_NO_LINK);

    /* the controller was switched off and on: numbering restarts at zero and must be accepted */
    ready("controller restarted");
    key.on = false;
    d.remote_source.sequence = 5000;
    run(400);
    CHECK(out.state == STATE_NO_LINK);
    key.on = true;
    key.sequence = 0;
    key.p.left_y = 0;
    run(700);
    CHECK(out.state == STATE_MANUAL);

    ready("one stray packet after a loss");
    key.on = false;
    run(400);
    send_key(6000);                                                 /* only sets the starting number */
    step();
    CHECK(out.state == STATE_NO_LINK);
    send_key(6001);
    step();
    CHECK(out.state == STATE_WAITING);
    run(400);
    CHECK(out.state == STATE_NO_LINK);
    send_key(6500);                                                 /* a stray packet, and only then the restart */
    step();
    key.on = true;
    key.sequence = 0;
    run(700);
    CHECK(out.state == STATE_MANUAL);
}

/* ------------------------------------------------------------------- the controller */
static void test_start(void)
{
    fresh("power-up");
    run(2000);
    CHECK(still() && out.state == STATE_WAITING);
    key.on = true;
    key.p.speed = 2;
    key.p.left_y = 800;                                             /* stick already pushed */
    run(2000);
    CHECK(still() && out.state == STATE_WAITING);
    key.p.left_y = 0;
    key.p.mode = MODE_ASSIST;                                       /* not in MANUAL */
    run(2000);
    CHECK(out.state == STATE_WAITING);
    key.p.mode = MODE_MANUAL;
    key.p.stop = true;
    run(2000);
    CHECK(out.state == STATE_STOPPED);
    key.p.stop = false;
    run(480);
    CHECK(out.state != STATE_MANUAL);
    run(80);
    CHECK(out.state == STATE_MANUAL && still());
    key.p.left_x = STICK_REST + 1;                                  /* any axis counts, also an unused one */
    ready("power-up, unused axis");
    fresh("power-up, unused axis");
    key.on = true;
    key.p.left_x = STICK_REST + 1;
    run(2000);
    CHECK(out.state == STATE_WAITING);
}

static void test_mixing(void)
{
    ready("mixing");
    struct { int ly, rx, ry, tank, speed, left, right; } cases[] = {
        { 1000, 0, 0, 0, 2, 1000, 1000 }, { -1000, 0, 0, 0, 2, -1000, -1000 },
        { 0, 1000, 0, 0, 2, 1000, -1000 }, { 0, -1000, 0, 0, 2, -1000, 1000 },      /* right stick right: turn right */
        { 1000, 1000, 0, 0, 2, 1000, 0 }, { 1000, 0, 0, 0, 0, 300, 300 }, { 1000, 0, 0, 0, 1, 600, 600 },
        { 0, 1000, 0, 0, 0, 300, -300 }, { 1000, 0, -1000, 1, 2, 1000, -1000 }, { 0, 1000, 1000, 1, 1, 0, 600 },
        { STICK_REST, -STICK_REST, 0, 0, 2, 0, 0 },
    };
    for (unsigned i = 0; i < sizeof cases / sizeof *cases; i++) {
        key.p.left_y = (int16_t)cases[i].ly;
        key.p.right_x = (int16_t)cases[i].rx;
        key.p.right_y = (int16_t)cases[i].ry;
        key.p.tank = cases[i].tank;
        key.p.speed = (uint8_t)cases[i].speed;
        run(1000);
        if (out.left != cases[i].left || out.right != cases[i].right) printf("  case %u: %d %d\n", i, out.left, out.right);
        CHECK(out.left == cases[i].left && out.right == cases[i].right);
    }
}

static void test_link_loss(void)
{
    ready("link loss");
    key.p.left_y = 1000;
    run(1000);
    CHECK(out.left == FULL);
    while (tick % 20 != 0) step();                                   /* a packet has just arrived */
    key.on = false;
    run(LINK_LOST_MS - 5);
    CHECK(out.left == FULL && out.state == STATE_MANUAL);
    run(5);
    CHECK(out.state == STATE_NO_LINK && out.left < FULL);
    run(STOP_RAMP_MS);
    CHECK(still());

    key.on = true;                                                  /* back, with the stick still pushed */
    run(3000);
    CHECK(still() && out.state == STATE_WAITING);
    key.p.left_y = 0;
    run(480);
    CHECK(out.state == STATE_WAITING);
    key.p.left_y = 500;                                             /* not long enough: starts over */
    run(100);
    key.p.left_y = 0;
    run(480);
    CHECK(out.state == STATE_WAITING);
    run(80);
    CHECK(out.state == STATE_MANUAL);
    key.p.left_y = 1000;
    run(1000);
    CHECK(out.left == FULL);

    ready("short gap");                                             /* 280 ms without packets is not a loss */
    key.p.left_y = 1000;
    run(1000);
    while (tick % 20 != 0) step();
    key.on = false;
    run(275);
    key.on = true;
    run(100);
    CHECK(out.left == FULL && out.state == STATE_MANUAL);
}

static void test_stop(void)
{
    ready("STOP");
    key.p.left_y = 1000;
    run(1000);
    while (tick % 20 != 15) step();
    key.p.stop = true;
    run(5 + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_STOPPED);
    key.p.stop = false;                                             /* released with the stick pushed */
    run(2000);
    CHECK(still() && out.state == STATE_STOPPED);
    key.p.left_y = 0;
    run(600);
    CHECK(out.state == STATE_MANUAL);

    ready("STOP for a single packet");
    run(3000);
    key.p.stop = true;
    while (tick % 20 != 0) step();
    run(20);
    key.p.stop = false;
    run(300);
    CHECK(out.state == STATE_STOPPED);

    ready("STOP with an old sequence number");
    run(3000);
    key.p.stop = true;
    send_key((uint16_t)(key.sequence - 100));
    key.p.stop = false;
    run(100);
    CHECK(out.state == STATE_STOPPED);
    run(600);
    CHECK(out.state == STATE_MANUAL);
}

static void test_emergency(void)
{
    ready("emergency stop");
    key.p.left_y = 1000;
    run(1000);
    sensors.emergency = true;
    run(5);
    CHECK(out.left == FULL);                                        /* one noisy reading is ignored */
    sensors.emergency = false;
    run(5);
    sensors.emergency = true;
    run(15);
    CHECK(still() && out.state == STATE_EMERGENCY);                 /* at once, no ramp */
    run(2000);
    sensors.emergency = false;
    run(2000);
    CHECK(still() && out.state == STATE_WAITING);                   /* released with the stick pushed */
    key.p.left_y = 0;
    run(600);
    CHECK(out.state == STATE_MANUAL);
    sensors.emergency = true;                                       /* sticks resting all the time */
    run(2000);
    sensors.emergency = false;
    run(400);
    CHECK(out.state == STATE_WAITING);
}

static void test_ramp(void)
{
    ready("ramp");
    key.p.left_y = 1000;
    while (tick % 20 != 15) step();
    run(5 + START_RAMP_MS / 2);
    CHECK(out.left > 400 && out.left < 620);
    run(START_RAMP_MS / 2);
    CHECK(out.left == FULL);
    key.p.left_y = -1000;
    int zeros = 0;
    for (int i = 0; i < 200; i++) {
        int16_t before = out.left;
        step();
        zeros += out.left == 0;
        CHECK(!(before > 0 && out.left < 0));                       /* never straight from one direction to the other */
    }
    CHECK(zeros >= 1 && out.left == -FULL);
    now += 200;                                                     /* the loop was held up: no jump afterwards */
    tick += 200;
    key.p.left_y = 0;
    send_key(key.sequence++);
    out = drive_step(&d, &sensors, now);
    CHECK(out.left < -850 && out.left > -FULL);
}

static void test_assisted(void)
{
    ready("assisted");
    key.p.mode = MODE_ASSIST;
    key.p.left_y = 1000;
    run(1000);
    CHECK(still() && out.state == STATE_ASSISTED);                  /* no sensors: no false promise */
    sensors = (sensors_t){ .front_known = false, .front_mm = 900 }; /* a last reading from a sensor that died */
    run(500);
    CHECK(still());
    sensors.front_known = true;
    run(1000);
    CHECK(out.left == FULL && out.right == FULL);
    sensors.front_mm = FRONT_LIMIT_MM - 1;
    run(STOP_RAMP_MS);
    CHECK(still());
    key.p.right_x = 1000;                                           /* turning away is allowed */
    run(1000);
    CHECK(out.left == 500 && out.right == -500);
    key.p.right_x = 0;
    key.p.left_y = -1000;                                           /* so is backing off */
    run(1000);
    CHECK(out.left == -FULL && out.right == -FULL);
    key.p.mode = MODE_MANUAL;
    key.p.left_y = 1000;
    run(1000);
    CHECK(out.left == FULL);
}

/* ------------------------------------------------------------------------ autonomy */
static void test_autonomy(void)
{
    autonomous("autonomy and its speed limit");
    pi.p = (pi_t){ 1000, 500 };
    key.p.speed = 0;
    run(1000);
    CHECK(out.left == 300 && out.right == 150);
    pi.p = (pi_t){ -200, 100 };                                     /* below the limit: untouched */
    run(1000);
    CHECK(out.left == -200 && out.right == 100);

    autonomous("small stick movement");
    key.p.left_y = STICK_TAKEOVER;
    run(500);
    CHECK(out.state == STATE_AUTONOMOUS && out.left == 400);

    autonomous("taking over by hand");
    key.p.left_y = STICK_TAKEOVER + 50;
    run(500);
    CHECK(out.state == STATE_MANUAL && out.left == out.right && out.left > 0 && out.left < 250);
    key.p.left_y = 0;
    run(2000);
    CHECK(out.state == STATE_MANUAL && still());                    /* does not come back by itself */
    key.p.auto_switch = false;
    run(100);
    key.p.auto_switch = true;
    run(400);
    CHECK(out.state == STATE_AUTONOMOUS);

    autonomous("controller lost during autonomy");
    key.on = false;
    run(LINK_LOST_MS + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_NO_LINK);
    key.on = true;
    run(3000);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("controller restarted with the switch on");
    key.on = false;
    run(1000);
    key.p.auto_switch = false;                                      /* moved while out of range: not seen */
    key.on = false;
    run(100);
    key.p.auto_switch = true;
    key.sequence = 0;
    key.on = true;
    run(3000);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("Pi goes quiet");
    pi.on = false;
    run(LINK_LOST_MS + 20 + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_MANUAL && !out.pi_alive);
    pi.on = true;
    run(3000);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("STOP during autonomy");
    key.p.stop = true;
    run(300);
    CHECK(still() && out.state == STATE_STOPPED);
    key.p.stop = false;
    run(3000);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("emergency stop during autonomy");
    sensors.emergency = true;
    run(100);
    sensors.emergency = false;
    run(3000);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("switch turned off");
    key.p.auto_switch = false;
    run(20 + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_MANUAL);

    autonomous("mode turned away and back");
    key.p.mode = MODE_MANUAL;
    run(300);
    CHECK(still());
    key.p.mode = MODE_AUTO;
    run(1000);
    CHECK(still() && out.state == STATE_MANUAL);

    ready("switched on before the Pi is there");
    key.p.mode = MODE_AUTO;
    key.p.auto_switch = true;
    run(500);
    pi.on = true;
    pi.p = (pi_t){ 500, 500 };
    run(1000);
    CHECK(still() && out.state == STATE_MANUAL);

    ready("Pi alone");                                              /* switch on, but the mode is MANUAL */
    pi.on = true;
    pi.p = (pi_t){ 500, 500 };
    key.p.auto_switch = true;
    run(1000);
    CHECK(still());
    key.p.mode = MODE_AUTO;
    run(1000);
    CHECK(still());
    fresh("Pi without a controller");
    pi.on = true;
    pi.p = (pi_t){ 500, 500 };
    run(5000);
    CHECK(still());
}

/* --------------------------------------------------------------------------- phone */
static void test_phone(void)
{
    fresh("phone");
    phone.on = true;
    phone.p = (phone_t){ 1000, 0, 1 };
    run(3000);
    CHECK(still());                                                 /* it, too, has to be let go first */
    phone.p.throttle = 0;
    run(700);
    CHECK(out.state == STATE_PHONE);
    phone.p.throttle = 1000;
    run(1000);
    CHECK(out.left == 600 && out.right == 600);
    phone.p.throttle = 0;
    phone.p.steering = 1000;
    run(1000);
    CHECK(out.left == 600 && out.right == -600);

    key.on = true;                                                  /* controller switched on: it takes over at once */
    key.p.left_y = 1000;
    run(60 + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_WAITING);
    phone.p.steering = 0;
    key.on = false;
    while (d.remote_source.alive) step();
    run(PHONE_AFTER_MS - LINK_LOST_MS - 10);
    CHECK(out.state == STATE_NO_LINK);
    run(20);
    CHECK(out.state == STATE_PHONE);

    phone.p.throttle = 1000;
    run(1000);
    phone.on = false;
    run(LINK_LOST_MS + 50 + STOP_RAMP_MS);
    CHECK(still() && out.state == STATE_NO_LINK);
    phone.on = true;
    run(2000);
    CHECK(still());

    ready("phone after STOP");                                      /* a STOP outlives the controller */
    key.p.stop = true;
    run(100);
    key.on = false;
    phone.on = true;
    run(3000);
    phone.p.throttle = 1000;
    run(1000);
    CHECK(still() && out.state == STATE_STOPPED);

    ready("phone while the controller is on");
    phone.on = true;
    run(1000);
    phone.p.throttle = 1000;
    run(1000);
    CHECK(still() && out.state == STATE_MANUAL);

    fresh("phone and the emergency stop");
    phone.on = true;
    run(2000);
    phone.p.throttle = 1000;
    run(500);
    sensors.emergency = true;
    run(15);
    CHECK(still());
    sensors.emergency = false;
    run(2000);
    CHECK(still());
}

static void test_drop(void)
{
    autonomous("the floor ends before the Pi");
    pi.p = (pi_t){ 600, 600 };
    run(1000);
    CHECK(out.left == 600);
    sensors.drop = true;
    step();
    CHECK(still() && out.state == STATE_AUTONOMOUS);
    pi.p = (pi_t){ 300, -300 };                                     /* turning on the spot moves a front wheel forwards too */
    run(500);
    CHECK(still());
    pi.p = (pi_t){ -300, -200 };
    run(500);
    CHECK(out.left == -300 && out.right == -200);
    sensors.drop = false;
    pi.p = (pi_t){ 600, 600 };
    run(1000);
    CHECK(out.left == 600 && out.right == 600);

    ready("the floor ends before a driver in MANUAL");
    sensors.drop = true;
    key.p.left_y = 1000;
    run(1000);
    CHECK(out.left == FULL && out.state == STATE_MANUAL);
}

static void test_status(void)
{
    ready("status line");
    key.p.left_y = -1000;
    sensors.battery_mv = 12600;
    run(1000);
    char text[LINE_SPACE], expected[LINE_SPACE];
    d.status_sequence = 65535;
    d.out.pi_alive = true;                                          /* the longest line there is */
    unsigned n = drive_status(&d, text);
    snprintf(expected, sizeof expected, "S,65535,1,-1000,-1000,1,1000,12600*%04X\n",
             crc16("S,65535,1,-1000,-1000,1,1000,12600", 34));
    CHECK(n == strlen(expected) && !memcmp(text, expected, n) && d.status_sequence == 0);
    CHECK(n < LINE_SPACE);
    key.p.speed = 0;
    sensors.battery_mv = 0;
    run(1000);
    drive_status(&d, text);
    CHECK(!strncmp(text, "S,0,1,-300,-300,0,300,0*", 24));
}

static void test_clock_wrap(void)
{
    ready("millisecond counter wraps after 49 days");
    now = UINT32_MAX - 1000;
    d.remote_source.heard = d.last_step = now;
    key.p.left_y = 1000;
    run(3000);
    CHECK(now < 5000 && out.left == FULL && out.state == STATE_MANUAL);
    key.on = false;
    run(LINK_LOST_MS + 20 + STOP_RAMP_MS);
    CHECK(still());
}

/* ----------------------------------------------- whatever happens: a random operator */
static uint32_t seed = 12345;
static uint32_t dice(uint32_t sides)
{
    seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5;
    return seed % sides;
}
static int16_t axis(void) { return dice(2) ? 0 : (int16_t)((int32_t)dice(2001) - 1000); }

static void test_random(uint32_t steps)
{
    fresh("random operator");
    uint32_t key_heard = 0, key_gap = 0, phone_heard = 0, pi_heard = 0, moving = 0, states = 0, emergency_since = 0, stop_since = 0;
    key.on = true;
    for (uint32_t i = 0; i < steps && failures < 20; i++) {
        if (dice(150) == 0) {
            switch (dice(15)) {
            case 0: key.p.left_y = axis(); key.p.right_x = axis(); break;
            case 1: key.p.right_y = axis(); key.p.left_x = axis(); break;
            case 2: case 3: key.p.left_x = key.p.left_y = key.p.right_x = key.p.right_y = 0; break;
            case 4: key.p.stop = !dice(10); break;
            case 5: key.p.mode = (uint8_t)dice(3); break;
            case 6: case 7: key.p.auto_switch = !key.p.auto_switch; break;
            case 8: key.p.tank = dice(2); key.p.speed = (uint8_t)dice(3); break;
            case 9: key.on = dice(8) != 0; if (!dice(3)) { key.sequence = (uint16_t)dice(65536); key_gap = now; } break;
            case 10: pi.on = dice(8) != 0; pi.p = (pi_t){ axis(), axis() }; break;
            case 11: phone.on = dice(2); phone.p = (phone_t){ axis(), axis(), (uint8_t)dice(3) }; break;
            case 12: sensors.emergency = !dice(10); break;
            case 13: sensors.front_known = dice(2); sensors.front_mm = (uint16_t)dice(1000); break;
            case 14: sensors.drop = !dice(3); break;
            }
        }
        if (dice(40) == 0) (dice(2) ? drive_radio_byte : drive_pi_byte)(&d, (uint8_t)dice(256), now);    /* noise */
        output_t before = out;
        step();
        if (key.on && tick % 20 == 0) key_heard = now;
        if (!key.on) key_gap = now;
        if (phone.on && tick % 50 == 0) phone_heard = now;
        if (pi.on && tick % 20 == 0) pi_heard = now;
        if (!sensors.emergency) emergency_since = now;
        if (!(key.on && key.p.stop)) stop_since = now;

        bool controller = now - key_heard < LINK_LOST_MS, handset = now - phone_heard < LINK_LOST_MS;
        const uint32_t late = LINK_LOST_MS + STOP_RAMP_MS + 5;
        moving += !still();
        states |= 1u << out.state;
        CHECK(abs(out.left) <= FULL && abs(out.right) <= FULL);
        /* nobody is sending: standing still */
        if (now - key_heard >= late && now - phone_heard >= late) CHECK(still());
        /* STOP or the emergency stop held: standing still, whoever is sending */
        if (now - emergency_since >= 20) CHECK(still());
        if (now - stop_since >= STOP_RAMP_MS + 200) CHECK(still());       /* a line or two may be lost to noise */
        /* no reversal without a pause, no jump: braking at most 34, starting at most 17 per 5 ms step */
        if (out.state != STATE_EMERGENCY) {
            CHECK(before.left * out.left >= 0 && before.right * out.right >= 0);
            CHECK(sensors.drop || (abs(out.left - before.left) <= 34 && abs(out.right - before.right) <= 34));
            CHECK(abs(out.left) - abs(before.left) <= 17 && abs(out.right) - abs(before.right) <= 17);
        }
        /* no floor ahead: nobody but a driver in MANUAL gets a wheel to turn forwards, not even for one more step */
        if (sensors.drop && out.state != STATE_MANUAL) CHECK(out.left <= 0 && out.right <= 0);
        /* each source only under its own conditions */
        if (out.state == STATE_AUTONOMOUS)
            CHECK(controller && now - pi_heard < LINK_LOST_MS && d.remote.mode == MODE_AUTO && d.remote.auto_switch);
        /* the controller silences the phone once it has been sending steadily (a restarted one needs up to
         * LINK_LOST_MS until its new numbering is accepted) */
        if (out.state == STATE_PHONE) CHECK(handset && now - key_gap < LINK_LOST_MS + 100);
        /* speeding up needs a live sender */
        if (abs(out.left) > abs(before.left)) CHECK(controller || handset);
    }
    CHECK(moving > steps / 20 && states == 0xFF);           /* the run did reach every state and did drive */
    printf("random operator: %.1f hours of driving, moving %u%% of the time, states seen 0x%02X\n",
           steps * 5.0 / 3600000, (unsigned)(100.0 * moving / steps), (unsigned)states);
}

int main(int count, char **argument)        /* test <seed> <steps of the random operator> */
{
    if (count != 3) return 2;
    seed = (uint32_t)atoi(argument[1]);
    test_lines(); test_numbers(); test_sequence(); test_start(); test_mixing(); test_link_loss(); test_stop(); test_emergency();
    test_ramp(); test_assisted(); test_autonomy(); test_phone(); test_drop(); test_status(); test_clock_wrap(); test_random((uint32_t)atoi(argument[2]));
    printf("%d checks, %d failed\n", checks, failures);
    return failures != 0;
}
