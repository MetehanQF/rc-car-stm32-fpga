#include "floor.h"

#include <string.h>

#include "board.h"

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
        f->let_go = board_us();
        f->waiting = true;
        f->fallen = 0;
        return;
    }
    uint32_t took = board_us() - f->let_go;
    uint8_t news = (uint8_t)(eyes_discharged() & ~f->fallen);
    for (unsigned i = 0; i < EYES; i++)
        if (news >> i & 1) f->took[i] = (uint16_t)(took < EYES_DARK ? took : EYES_DARK);
    f->fallen |= news;
    if (passed < FLOOR_SAMPLE_MS) return;
    for (unsigned i = 0; i < EYES; i++) f->sum[i] += f->fallen >> i & 1 ? f->took[i] : EYES_DARK;
    f->rounds++;
    sample(f, 1, f->fallen != 0);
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

bool floor_eyes(floor_t *f, int32_t us[EYES])
{
    if (!f->rounds || !f->armed[1]) return false;
    for (unsigned i = 0; i < EYES; i++) us[i] = (int32_t)(f->sum[i] / f->rounds);
    memset(f->sum, 0, sizeof f->sum);
    f->rounds = 0;
    return true;
}
