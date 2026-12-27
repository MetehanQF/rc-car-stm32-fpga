#include "floor.h"

#include <string.h>

void floor_init(floor_t *f, uint32_t now)
{
    memset(f, 0, sizeof *f);
    f->last = now;
    eyes_charge(true);
}

static void sample(floor_t *f, unsigned place, bool there)
{
    if (there) {
        f->without[place] = 0;
        if (f->with[place] < FLOOR_ARM_AFTER) f->with[place]++;
        if (f->with[place] >= FLOOR_ARM_AFTER) f->armed[place] = true;
        if (f->with[place] >= FLOOR_GONE_AFTER) f->gone[place] = false;
    } else {
        f->with[place] = 0;
        if (f->without[place] < FLOOR_GONE_AFTER) f->without[place]++;
        if (f->without[place] >= FLOOR_GONE_AFTER) f->gone[place] = true;
    }
}

/* The eyes' capacitors are charged for the first part of each round, then have EYES_WAIT_MS to discharge through
 * whatever light comes back. */
void floor_poll(floor_t *f, uint32_t now)
{
    uint32_t passed = now - f->last;
    if (!f->waiting) {
        if (passed < FLOOR_SAMPLE_MS - EYES_WAIT_MS) return;
        eyes_charge(false);
        f->waiting = true;
        return;
    }
    if (passed < FLOOR_SAMPLE_MS) return;
    sample(f, 1, (eyes_discharged() & EYES_ALL) != 0);
    sample(f, 0, corner_floor(false));
    sample(f, 2, corner_floor(true));
    eyes_charge(true);
    f->waiting = false;
    f->last = now;
}

bool floor_drop(const floor_t *f)
{
    for (unsigned i = 0; i < FLOOR_COUNT; i++) if (f->armed[i] && f->gone[i]) return true;
    return false;
}

void floor_report(const floor_t *f, int32_t place[FLOOR_COUNT])
{
    for (unsigned i = 0; i < FLOOR_COUNT; i++) place[i] = !f->armed[i] ? -1 : f->gone[i] ? 0 : 1;
}
