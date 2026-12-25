/* Copy this file to config.h (same folder) and set your own password. config.h is gitignored. */
#ifndef BRIDGE_CONFIG_H
#define BRIDGE_CONFIG_H

/* The network the rover opens for the phone. The password needs 8 to 63 characters; the sketch does not
 * build with the empty one, so the rover never ends up with a password that is on GitHub. */
#define WIFI_AP_SSID     "C-Rover"
#define WIFI_AP_PASSWORD ""

/* The secret shared with the handheld controller: exactly 16 characters, the same in its config.h. Leave it empty
 * while there is no controller; the bridge then does not listen for one. */
#define RADIO_KEY ""

/* Serial line to the STM32: RX to its PA2, TX to its PA3. */
#define STM32_RX_PIN 16
#define STM32_TX_PIN 17

#endif
