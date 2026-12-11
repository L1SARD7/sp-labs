#ifndef METRICS_STM32_H
#define METRICS_STM32_H
#include "recorder_io.h"
void metrics_board_init(void);
void metrics_tick(void);
uint32_t metrics_rx_bytes(void);
void metrics_stack_paint(void);
uint64_t metrics_now_us(void *context);
const RecorderIo *recorder_board(void);
#endif
