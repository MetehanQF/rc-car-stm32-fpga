/* The main loop: reads what came in, decides, drives, reports. */
#ifndef ROVER_H
#define ROVER_H

#include "drive.h"
#include "sensing.h"

#define STEP_MS   5
#define STATUS_MS 100           /* S and, to the radio, D */
#define RANGES_MS 50            /* D to the Pi */

typedef struct {
    drive_t   drive;
    sensing_t sensing;
    uint32_t  last_step, last_status, last_ranges;
    uint16_t  gyro_sequence, ranges_sequence;
} rover_t;

void rover_init(rover_t *r);
void rover_pass(rover_t *r);    /* over and over; returns within a fraction of a millisecond */

#endif
