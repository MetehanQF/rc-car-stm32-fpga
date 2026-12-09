/*
 * Configuration for the vehicle_wifi sketch.
 *
 * Copy this file to config.h next to vehicle_wifi.ino and set your own
 * network name and password:
 *
 *     cp config.example.h vehicle_wifi/config.h
 *
 * config.h is gitignored so the password never ends up in the repository.
 */

#ifndef RESCUE_ROBOT_CONFIG_H
#define RESCUE_ROBOT_CONFIG_H

/* Wi-Fi access point opened by the vehicle. The phone joins this network and
 * opens http://192.168.4.1. The password must be at least 8 characters. */
#define WIFI_AP_SSID "rescue-car"
#define WIFI_AP_PASSWORD "change-me"

#endif /* RESCUE_ROBOT_CONFIG_H */
