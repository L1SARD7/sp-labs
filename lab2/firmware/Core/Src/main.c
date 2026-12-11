#include "board.h"
#include "lab2.h"

int main(void)
{
    Lab2 app;
    lab2_init(&app, board_start());
    for (;;) {
        lab2_step(&app);
        board_idle();
    }
}
