#include "rover.h"

#include <string.h>

#include "board.h"

void rover_init(rover_t *r)
{
    uint32_t now = board_ms();
    memset(r, 0, sizeof *r);
    r->last_step = r->last_status = r->last_ranges = r->last_eyes = now;
    drive_init(&r->drive, now);
    sensing_init(&r->sensing, now);
    floor_init(&r->floor, now);
}

/* G,<sequence>,<mrad/s>: how fast the rover turns, to the left positive, 50 times a second */
static void send_turn_rate(rover_t *r, uint32_t now)
{
    char text[LINE_SPACE];
    int32_t field[2];
    if (!sensing_turn_rate(&r->sensing, now, &field[1])) return;
    field[0] = r->gyro_sequence++;
    board_write(PORT_PI, text, write_line(text, 'G', field, 2));
}

/* D,<sequence>,<mm>,<mm>,<mm>,<mm>,<mm>: distances from right to left; -1 not working, 9999 nothing in reach */
static void send_ranges(rover_t *r, port_t port, uint32_t now)
{
    char text[LINE_SPACE];
    int32_t field[1 + TOF_COUNT];
    field[0] = r->ranges_sequence++;
    sensing_ranges(&r->sensing, now, field + 1);
    board_write(port, text, write_line(text, 'D', field, 1 + TOF_COUNT));
}

/* F,<sequence>,<right>,<middle>,<left>: 1 floor in front of the wheel, 0 none, -1 no sensor seen there yet */
static void send_floor(rover_t *r)
{
    char text[LINE_SPACE];
    int32_t field[1 + FLOOR_COUNT];
    field[0] = r->floor_sequence++;
    floor_report(&r->floor, field + 1);
    board_write(PORT_PI, text, write_line(text, 'F', field, 1 + FLOOR_COUNT));
}

/* L,<sequence>,<us> x 8: how dark the floor is under the line sensor's eyes, from right to left */
static void send_eyes(rover_t *r)
{
    char text[LINE_SPACE];
    int32_t field[1 + EYES];
    if (!floor_eyes(&r->floor, field + 1)) return;
    field[0] = r->eyes_sequence++;
    board_write(PORT_PI, text, write_line(text, 'L', field, 1 + EYES));
}

void rover_pass(rover_t *r)
{
    uint32_t now = board_ms();
    uint8_t byte;
    while (board_read(PORT_RADIO, &byte)) drive_radio_byte(&r->drive, byte, now);
    while (board_read(PORT_PI, &byte)) drive_pi_byte(&r->drive, byte, now);
    board_poll();
    sensing_poll(&r->sensing, now);
    floor_poll(&r->floor, now);
    send_turn_rate(r, now);

    if (now - r->last_step < STEP_MS) return;
    r->last_step = now;

    sensors_t sensors = { .emergency = board_emergency(), .battery_mv = board_battery_mv(), .drop = floor_drop(&r->floor) };
    sensors.front_known = sensing_front(&r->sensing, now, &sensors.front_mm);
    output_t out = drive_step(&r->drive, &sensors, now);
    board_motors(out.left, out.right);
    /* Fed only here: if this loop or its clock stops, the watchdog restarts the board, and after a
     * restart the rover waits for the sticks to be let go. */
    board_watchdog_feed();

    bool blink = now % 500 < 250;
    board_leds((leds_t){
        .link = r->drive.remote_source.alive || (r->drive.phone_source.alive && blink),
        .autonomous = out.state == STATE_AUTONOMOUS,
        .stopped = out.state == STATE_STOPPED || out.state == STATE_EMERGENCY ||
                   ((out.state == STATE_NO_LINK || out.state == STATE_WAITING) && blink),
        .pi = out.pi_alive,
    });
    if (now - r->last_status >= STATUS_MS) {
        char text[LINE_SPACE];
        unsigned length = drive_status(&r->drive, text);
        r->last_status = now;
        board_write(PORT_RADIO, text, length);
        board_write(PORT_PI, text, length);
        send_ranges(r, PORT_RADIO, now);
    }
    if (now - r->last_ranges >= RANGES_MS) {
        r->last_ranges = now;
        send_ranges(r, PORT_PI, now);
        send_floor(r);
    } else if (sensors.drop != r->drop) {               /* news that should not wait */
        send_floor(r);
    }
    r->drop = sensors.drop;
    if (now - r->last_eyes >= EYES_MS) {
        r->last_eyes = now;
        send_eyes(r);
    }
}
