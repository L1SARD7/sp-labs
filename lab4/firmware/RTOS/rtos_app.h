#ifndef LR4_RTOS_APP_H
#define LR4_RTOS_APP_H
#include <stdbool.h>
#include <stdint.h>
#include "text.h"
#include "journal.h"
struct Recorder;
Text *rtos_text(void);
uint32_t rtos_lock(void);
void rtos_unlock(uint32_t mask);
void rtos_mask_start(void);
void rtos_storage_wake(void);
bool rtos_running(void);
void rtos_start(struct Recorder *app);
void rtos_sleep_ms(uint32_t ms);
bool rtos_uart_write(const char *text);
void rtos_uart_drain(void);
void rtos_uart_wait_completion(void);
void rtos_uart_complete_from_isr(void);
void rtos_rx_wake_from_isr(void);
void rtos_event_wake_from_isr(void);
void rtos_irq_enter(void);
void rtos_irq_exit(void);
void rtos_tick(void);
void rtos_phase_begin(void);
void rtos_wait_storage_idle(void);
uint64_t rtos_busy_us(uint64_t window);
void rtos_memory(Text *line);
bool rtos_command(const char *command);
void rtos_diagnostic_text(const char *text);
#endif
