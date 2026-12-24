/* STM32F407 Discovery on the rover. Everything that touches hardware is behind these functions. */
#ifndef BOARD_H
#define BOARD_H

#include <stdbool.h>
#include <stdint.h>

typedef enum { PORT_RADIO, PORT_PI, PORT_COUNT } port_t;

typedef struct { bool link, autonomous, stopped, pi; } leds_t;

void board_init(void);
uint32_t board_ms(void);
void board_watchdog_feed(void);                         /* must come at least every 60 ms */
void board_motors(int16_t left, int16_t right);         /* -1000..1000 */
bool board_emergency(void);                             /* the drivers' enable line is low */
void board_leds(leds_t on);

bool board_read(port_t port, uint8_t *byte);            /* 0 stands for a reception error */
void board_write(port_t port, const char *text, unsigned length);
void board_poll_transmit(void);                         /* sends what is waiting, never blocks */

#endif
