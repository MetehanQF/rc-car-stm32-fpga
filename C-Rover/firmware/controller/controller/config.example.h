/* Copy this file to config.h (same folder) and fill it in. config.h is gitignored. */
#pragma once

/* The secret shared with the rover's bridge: exactly 16 characters, the same as in esp32/bridge/config.h.
 * The sketch does not build with the empty one. */
#define RADIO_KEY ""

/* The red button: 0 for a contact that closes when it is pressed, 1 for one that opens (that one also notices a
 * broken wire). */
#define STOP_OPENS_WHEN_PRESSED 0

/* 1 when the picture is upside down. */
#define SCREEN_FLIPPED 0
