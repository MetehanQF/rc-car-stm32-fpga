#include "rover.h"

void board_init(void);

int main(void)
{
    static rover_t rover;
    board_init();
    rover_init(&rover);
    for (;;) rover_pass(&rover);
}
