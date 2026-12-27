#include "drive.h"

#include <string.h>

static int32_t absolute(int32_t v) { return v < 0 ? -v : v; }
static int32_t clamp(int32_t v, int32_t limit) { return v > limit ? limit : v < -limit ? -limit : v; }

static bool any_axis_beyond(const remote_t *r, int32_t limit)
{
    return absolute(r->left_x) > limit || absolute(r->left_y) > limit ||
           absolute(r->right_x) > limit || absolute(r->right_y) > limit;
}

static int32_t speed_limit(uint8_t level)
{
    static const int16_t limit[] = { 300, 600, FULL };
    return limit[level > 2 ? 0 : level];
}

/* Nothing around the middle, then rising from zero, so leaving the dead zone is not a jump. */
static int32_t stick(int32_t v)
{
    if (absolute(v) <= STICK_REST) return 0;
    return (v - (v > 0 ? STICK_REST : -STICK_REST)) * FULL / (FULL - STICK_REST);
}

void drive_init(drive_t *d, uint32_t now)
{
    memset(d, 0, sizeof *d);
    d->locked = d->phone_locked = true;
    d->remote_source.heard = d->last_step = now;
}

/* ------------------------------------------------------------------ packets */
static void remote_packet(drive_t *d, const remote_t *r, uint32_t now)
{
    /* A switch moved while the link was down shows up here too, but the rover is locked then. */
    bool switched_on = r->auto_switch && !d->remote.auto_switch;
    d->remote = *r;

    bool resting = !any_axis_beyond(r, STICK_REST) && (d->started || r->mode == MODE_MANUAL);
    if (resting && !d->resting) d->resting_since = now;
    d->resting = resting;

    if (switched_on) d->autonomous = true;      /* the next step takes it back unless every condition is met */
    if (any_axis_beyond(r, STICK_TAKEOVER)) d->autonomous = false;
}

static void phone_packet(drive_t *d, const phone_t *p, uint32_t now)
{
    d->phone = *p;
    bool resting = absolute(p->throttle) <= STICK_REST && absolute(p->steering) <= STICK_REST;
    if (resting && !d->phone_resting) d->phone_resting_since = now;
    d->phone_resting = resting;
}

void drive_radio_byte(drive_t *d, uint8_t byte, uint32_t now)
{
    uint16_t sequence;
    remote_t remote;
    phone_t phone;
    if (!line_feed(&d->radio_line, byte)) return;
    if (parse_remote(d->radio_line.text, &sequence, &remote)) {
        /* STOP is obeyed even when the packet is out of order: it can only make things safer. Every STOP
         * packet starts the wait for resting sticks over, so it ends REST_MS after the button is released. */
        if (remote.stop) {
            d->stop_latched = d->locked = true;
            d->resting = false;
        }
        if (source_accept(&d->remote_source, sequence, now)) remote_packet(d, &remote, now);
    } else if (parse_phone(d->radio_line.text, &sequence, &phone)) {
        if (source_accept(&d->phone_source, sequence, now)) phone_packet(d, &phone, now);
    }
}

void drive_pi_byte(drive_t *d, uint8_t byte, uint32_t now)
{
    uint16_t sequence;
    pi_t pi;
    if (line_feed(&d->pi_line, byte) && parse_pi(d->pi_line.text, &sequence, &pi) &&
        source_accept(&d->pi_source, sequence, now)) d->pi = pi;
}

/* ---------------------------------------------------------------- decisions */
static void update_permissions(drive_t *d, bool emergency, uint32_t now)
{
    source_check(&d->remote_source, now);
    source_check(&d->phone_source, now);
    source_check(&d->pi_source, now);

    if (d->remote_source.alive) {
        d->remote_seen = true;
        d->remote_quiet = false;
        d->phone_locked = true;                             /* the controller always comes first */
        d->phone_resting = false;
    } else {
        d->locked = true;
        d->resting = false;
        if (now - d->remote_source.heard >= PHONE_AFTER_MS) d->remote_quiet = true;
    }
    if (!d->phone_source.alive) {
        d->phone_locked = true;
        d->phone_resting = false;
    }
    if (emergency) {
        d->locked = d->phone_locked = true;
        d->resting = d->phone_resting = false;
    }

    if (d->locked && d->resting && now - d->resting_since >= REST_MS) {
        d->locked = d->stop_latched = false;
        d->started = true;
    }
    if (d->phone_locked && d->phone_resting && d->remote_quiet && !d->stop_latched &&
        now - d->phone_resting_since >= REST_MS) d->phone_locked = false;

    if (d->locked || d->remote.mode != MODE_AUTO || !d->remote.auto_switch || !d->pi_source.alive)
        d->autonomous = false;
}

static void mix(int32_t throttle, int32_t steering, int32_t limit, int32_t *left, int32_t *right)
{
    *left = clamp(throttle + steering, FULL) * limit / FULL;
    *right = clamp(throttle - steering, FULL) * limit / FULL;
}

static void wanted_speed(const drive_t *d, const sensors_t *s, int32_t *left, int32_t *right)
{
    *left = *right = 0;
    if (!d->locked && d->autonomous) {
        /* The speed switch caps the autonomy; both sides shrink together so the curve stays the same. */
        int32_t limit = speed_limit(d->remote.speed);
        int32_t fastest = absolute(d->pi.left) > absolute(d->pi.right) ? absolute(d->pi.left) : absolute(d->pi.right);
        *left = d->pi.left;
        *right = d->pi.right;
        if (fastest > limit) {
            *left = *left * limit / fastest;
            *right = *right * limit / fastest;
        }
    } else if (!d->locked) {
        const remote_t *r = &d->remote;
        int32_t limit = speed_limit(r->speed);
        if (r->tank) {
            *left = stick(r->left_y) * limit / FULL;
            *right = stick(r->right_y) * limit / FULL;
        } else {
            mix(stick(r->left_y), stick(r->right_x), limit, left, right);
        }
        /* Without working sensors "assisted" would promise a protection that is not there: treat it as blocked. */
        bool blocked = !s->front_known || s->front_mm < FRONT_LIMIT_MM;
        int32_t forward = (*left + *right) / 2;
        if (r->mode == MODE_ASSIST && blocked && forward > 0) {
            *left -= forward;                               /* turning on the spot is still allowed */
            *right -= forward;
        }
    } else if (!d->phone_locked) {
        mix(stick(d->phone.throttle), stick(d->phone.steering), speed_limit(d->phone.speed), left, right);
    }
}

/* Is this somebody who does not see for themselves: the Pi, the phone, or a driver who asked for assistance? */
static bool minds_drops(const drive_t *d)
{
    return d->locked || d->autonomous || d->remote.mode != MODE_MANUAL;
}

static state_t current_state(const drive_t *d, bool emergency)
{
    if (emergency) return STATE_EMERGENCY;
    if (d->stop_latched) return STATE_STOPPED;          /* also with the controller gone: the phone cannot drive then */
    if (d->remote_source.alive) {
        if (d->locked) return STATE_WAITING;
        if (d->autonomous) return STATE_AUTONOMOUS;
        return d->remote.mode == MODE_ASSIST ? STATE_ASSISTED : STATE_MANUAL;
    }
    if (!d->phone_locked) return STATE_PHONE;
    return d->remote_seen ? STATE_NO_LINK : STATE_WAITING;
}

/* Moves towards the wanted speed. A reversal stops at zero for one step, which also gives the
 * half-bridges their pause: both inputs are off for a whole step (at least 2 ms). */
static int16_t ramp(int32_t speed, int32_t wanted, int32_t ms)
{
    if ((speed > 0 && wanted < 0) || (speed < 0 && wanted > 0)) wanted = 0;
    bool braking = absolute(wanted) < absolute(speed);
    int32_t step = FULL * ms / (braking ? STOP_RAMP_MS : START_RAMP_MS) + 1;
    if (absolute(wanted - speed) <= step) return (int16_t)wanted;
    return (int16_t)(speed + (wanted > speed ? step : -step));
}

output_t drive_step(drive_t *d, const sensors_t *sensors, uint32_t now)
{
    uint32_t ms = now - d->last_step;
    d->last_step = now;
    if (ms > 20) ms = 20;

    if (!sensors->emergency) d->emergency_steps = 0;
    else if (d->emergency_steps < ESTOP_STEPS) d->emergency_steps++;
    bool emergency = d->emergency_steps >= ESTOP_STEPS;
    d->battery_mv = sensors->battery_mv;

    update_permissions(d, emergency, now);
    int32_t left, right;
    wanted_speed(d, sensors, &left, &right);
    bool stop = emergency;
    if (sensors->drop && minds_drops(d)) {
        if (left > 0 || right > 0) left = right = 0;            /* straight or curved backwards is the way out */
        if (d->out.left > 0 || d->out.right > 0) stop = true;
    }
    d->out.left = stop ? 0 : ramp(d->out.left, left, (int32_t)ms);
    d->out.right = stop ? 0 : ramp(d->out.right, right, (int32_t)ms);
    d->out.state = current_state(d, emergency);
    d->out.pi_alive = d->pi_source.alive;
    return d->out;
}

/* ------------------------------------------------------------------- status */
unsigned drive_status(drive_t *d, char *text)
{
    const int32_t field[] = { d->status_sequence++, d->out.state, d->out.left, d->out.right, d->out.pi_alive,
                              speed_limit(d->remote.speed),     /* so the Pi can plan with it instead of being cut */
                              d->battery_mv };
    return write_line(text, 'S', field, sizeof field / sizeof *field);
}
