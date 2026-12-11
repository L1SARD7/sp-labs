#include "board.h"
#include "metrics_stm32.h"
#include "recorder.h"
#include "rtos_app.h"
static Recorder recorder;
int main(void) {
    metrics_stack_paint();
#ifndef LR4_DIAG_ONLY
    recorder_init(&recorder,recorder_board());
#else
    recorder=(Recorder){.io=recorder_board(),.imu_period_us=20000,.phase_end=UINT64_MAX,.scenario=1};
    Text *text=rtos_text();
    text_start(text,"BOOT lab=4 build=");text_append(text,recorder.io->build_id);
    text_append(text," variant=os-tests kernel=FreeRTOS-V11.1.0 domain=Wokwi\r\n");
    recorder.io->base->serial_write(recorder.io->base->context,text->bytes);
#endif
    rtos_start(&recorder);
    for (;;) { }
}
