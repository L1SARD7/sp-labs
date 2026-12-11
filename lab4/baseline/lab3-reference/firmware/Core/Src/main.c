#include "board.h"
#include "metrics_stm32.h"
#include "recorder.h"

static Recorder recorder;

int main(void)
{
    metrics_stack_paint();
    recorder_init(&recorder, recorder_board());
    (void)recorder_fixture_selftest(&recorder);
    recorder_console_ready(&recorder);
    for (;;) {
        recorder_step(&recorder);
        board_idle();
    }
}
