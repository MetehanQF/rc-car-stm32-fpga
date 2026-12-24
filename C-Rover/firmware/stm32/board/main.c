#include "board.h"
#include "drive.h"

#define STEP_MS   5
#define STATUS_MS 100

int main(void)
{
    static drive_t drive;
    board_init();
    uint32_t last_step = board_ms(), last_status = last_step;
    drive_init(&drive, last_step);

    for (;;) {
        uint32_t now = board_ms();
        uint8_t byte;
        while (board_read(PORT_RADIO, &byte)) drive_radio_byte(&drive, byte, now);
        while (board_read(PORT_PI, &byte)) drive_pi_byte(&drive, byte, now);
        board_poll_transmit();

        if (now - last_step < STEP_MS) continue;
        last_step = now;

        /* Stage 2 fills in the distance sensors; until then assisted mode does not drive forwards. */
        sensors_t sensors = { .emergency = board_emergency() };
        output_t out = drive_step(&drive, &sensors, now);
        board_motors(out.left, out.right);
        /* Fed only here: if this loop or its clock stops, the watchdog restarts the board, and after a
         * restart the rover waits for the sticks to be let go. */
        board_watchdog_feed();

        bool blink = now % 500 < 250;
        board_leds((leds_t){
            .link = drive.remote_source.alive || (drive.phone_source.alive && blink),
            .autonomous = out.state == STATE_AUTONOMOUS,
            .stopped = out.state == STATE_STOPPED || out.state == STATE_EMERGENCY ||
                       ((out.state == STATE_NO_LINK || out.state == STATE_WAITING) && blink),
            .pi = out.pi_alive,
        });
        if (now - last_status >= STATUS_MS) {
            char text[48];
            unsigned length = drive_status(&drive, text);
            last_status = now;
            board_write(PORT_RADIO, text, length);
            board_write(PORT_PI, text, length);
        }
    }
}
