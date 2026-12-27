/* Who may drive, and how fast the wheels turn. The rules are those of C-Rover/docs/kumanda.md, highest
 * first: emergency stop, STOP on the controller, link watchdog, sticks, Pi, phone.
 *
 * One rule runs through all of it: after any kind of stop the rover does not set off by itself. The
 * sticks have to rest in the middle first, and autonomy has to be switched on again.
 * No hardware in here; test/ runs it on a PC. */
#ifndef DRIVE_H
#define DRIVE_H

#include "link.h"

#define FULL            1000    /* output for full speed */
#define STICK_REST      60      /* a stick this close to the middle counts as let go */
#define STICK_TAKEOVER  200     /* pushing a stick further than this takes over from the autonomy */
#define REST_MS         500     /* how long the sticks must rest before the rover may move again */
#define PHONE_AFTER_MS  1000    /* the phone is listened to once the controller has been silent this long */
#define STOP_RAMP_MS    150     /* full speed to standstill */
#define START_RAMP_MS   300     /* standstill to full speed; gentler on the gearboxes and the supply */
#define ESTOP_STEPS     3       /* steps the emergency stop input must read pressed; the hardware is instant */
#define FRONT_LIMIT_MM  200     /* assisted mode: nothing closer than this ahead, or no driving forwards */
/* At a drop, no wheel turns forwards, unless somebody drives in MANUAL and has to see for themselves. There is no ramp
 * then: from the sensors to the front wheels it is 5 cm. */

typedef enum {                  /* sent as a number in the status line */
    STATE_WAITING,              /* not allowed to move yet: let go of the sticks (at power-up also MANUAL) */
    STATE_MANUAL,
    STATE_ASSISTED,
    STATE_AUTONOMOUS,
    STATE_PHONE,
    STATE_STOPPED,              /* STOP on the controller */
    STATE_NO_LINK,
    STATE_EMERGENCY,
} state_t;

typedef struct {
    bool     emergency;         /* the drivers' enable line is low */
    bool     front_known;       /* the distance sensors are there and fresh */
    uint16_t front_mm;
    uint16_t battery_mv;        /* 0 when it is not measured */
    bool     drop;              /* no floor in front of a wheel (floor.h) */
} sensors_t;

typedef struct {
    int16_t left, right;        /* -1000..1000 */
    state_t state;
    bool    pi_alive;
} output_t;

typedef struct {
    line_t   radio_line, pi_line;
    source_t remote_source, phone_source, pi_source;
    remote_t remote;
    phone_t  phone;
    pi_t     pi;

    bool     locked, stop_latched;                  /* controller */
    bool     started;                               /* unlocked once since power-up */
    bool     resting;
    uint32_t resting_since;
    bool     remote_seen, remote_quiet;
    bool     autonomous;

    bool     phone_locked, phone_resting;
    uint32_t phone_resting_since;

    uint8_t  emergency_steps;
    uint32_t last_step;
    uint16_t status_sequence;
    uint16_t battery_mv;
    output_t out;
} drive_t;

void drive_init(drive_t *d, uint32_t now);
void drive_radio_byte(drive_t *d, uint8_t byte, uint32_t now);
void drive_pi_byte(drive_t *d, uint8_t byte, uint32_t now);
output_t drive_step(drive_t *d, const sensors_t *sensors, uint32_t now);    /* every 2..20 ms */

/* S,<sequence>,<state>,<left>,<right>,<pi alive>,<speed limit>,<battery mV>*<crc>\n ; returns the length. `text` holds
 * LINE_SPACE bytes. */
unsigned drive_status(drive_t *d, char *text);

#endif
