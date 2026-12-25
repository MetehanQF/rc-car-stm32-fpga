/* What the handheld controller and the rover's bridge say to each other over ESP-NOW. The same file is in both
 * sketches (esp32/bridge and controller/controller); a test compares them.
 *
 * Both give themselves a fixed address, so there is nothing to pair: whoever has the same RADIO_KEY belongs
 * together. The key encrypts every packet; without it nobody can steer the rover. */
#pragma once
#include <stdint.h>

const uint8_t RADIO_CHANNEL = 1;
const uint8_t ROVER_ADDRESS[6]      = { 0x02, 0x43, 0x52, 0x4F, 0x56, 0x01 };    /* 0x02: not a maker's address */
const uint8_t CONTROLLER_ADDRESS[6] = { 0x02, 0x43, 0x52, 0x4F, 0x56, 0x02 };

struct __attribute__((packed)) StickPacket {            /* controller -> rover, 50 a second; becomes the K line */
  uint8_t  kind;                                        /* 'K' */
  uint16_t sequence;
  int16_t  axis[4];                                     /* left x, left y, right x, right y: -1000..1000 */
  uint8_t  switches, buttons;                           /* bits as in C-Rover/docs/kumanda.md */
};

struct __attribute__((packed)) ReportPacket {           /* rover -> controller, 10 a second */
  uint8_t  kind;                                        /* 'S' */
  uint8_t  stm32;                                       /* 0: the STM32 does not talk to the bridge */
  uint8_t  state, pi;
  int16_t  left, right;
  uint16_t battery;                                     /* mV, 0 when not measured */
  int16_t  range[5];                                    /* mm from right to left; -1 broken, 9999 nothing in reach */
};
