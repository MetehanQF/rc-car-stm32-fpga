/* Is there still a floor in front of the wheels? Three places under the front bumper are watched: both corners, each by
 * an infrared switch that looks down (FC-51), and the middle by the eight eyes of the QTR-8RC line sensor. How long each
 * of those takes to see its light again also tells how dark the floor is there; the Pi finds the line in it.
 *
 * A place counts only once it has seen the floor for a while since power-up; before that it may not be fitted, or the
 * rover stands on a bench. From then on "no floor" is believed at once. A wire that breaks reads as "no floor".
 * A floor that swallows infrared light, such as a black carpet, looks like none.
 * No hardware in here; test/ runs it on a PC. */
#ifndef FLOOR_H
#define FLOOR_H

#include <stdbool.h>
#include <stdint.h>

#define FLOOR_COUNT   3         /* right corner, middle, left corner */
#define EYES          8         /* from right to left, 9.5 mm apart */

#define FLOOR_SAMPLE_MS  5      /* each place is looked at so often */
#define EYES_WAIT_MS     3      /* an eye above a floor, even a dark one, has discharged by then (Pololu: black 2.5 ms) */
#define EYES_DARK        3000   /* us; stands for an eye that has not */
#define FLOOR_GONE_AFTER 2      /* samples in a row without a floor */
#define FLOOR_ARM_AFTER  40     /* samples in a row with one, before the place counts */

/* ---- what the board provides ---- */
void eyes_charge(bool on);              /* on: drive the eyes' wires high; off: let go of them */
uint8_t eyes_discharged(void);          /* one bit for each eye whose wire has fallen again: light came back; bit 0 right */
bool corner_floor(bool left);

/* ---- */
typedef struct {
    uint32_t last;
    bool     waiting;                   /* the eyes were let go and are discharging */
    uint32_t let_go;                    /* us */
    uint8_t  fallen;                    /* eyes that have discharged in this round */
    uint16_t took[EYES];                /* and how long that took, us */
    uint32_t sum[EYES];                 /* over the rounds since floor_eyes() */
    uint8_t  rounds;
    uint8_t  with[FLOOR_COUNT], without[FLOOR_COUNT];       /* samples in a row */
    bool     armed[FLOOR_COUNT], gone[FLOOR_COUNT];
} floor_t;

void floor_init(floor_t *f, uint32_t now);
void floor_poll(floor_t *f, uint32_t now);                  /* as often as possible */
bool floor_drop(const floor_t *f);                          /* at least one place that counts has lost the floor */
void floor_report(const floor_t *f, int32_t place[FLOOR_COUNT]);        /* 1 floor, 0 none, -1 not seen yet */
/* How long each eye took on average since the last call, us, from right to left: the darker, the longer. False when there
 * is nothing new, or no line sensor. */
bool floor_eyes(floor_t *f, int32_t us[EYES]);

#endif
