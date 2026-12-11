#ifndef LR5_BSP_H
#define LR5_BSP_H
#include "text.h"
#include "transport.h"
#include <stdbool.h>
#include <stdint.h>
enum { BSP_MORE, BSP_DONE, BSP_WAIT };
enum { BSP_RX_CAPACITY = 16 };
typedef struct {
    uint8_t head, tail, ready;
    uint32_t extra_irq_us, idle_irq_us;
    uint32_t at[BSP_RX_CAPACITY];
    uint8_t bytes[BSP_RX_CAPACITY];
} BspRxGate;
extern volatile BspRxGate bsp_rx_gate;
typedef struct {
    uint8_t op[24], value[24], count, index, bit, phase, byte, data[6], used;
    uint32_t stretch;
    bool stretching;
    IoStatus status;
} BspI2c;
typedef struct {
    uint8_t prefix[4], prefix_n;
    uint16_t index, length;
    uint8_t const *out;
    uint8_t *in;
    bool pending;
    uint32_t progress;
    IoStatus status;
} BspSpi;
void bsp_init(void);
void bsp_task_enter(void *active);
uint64_t bsp_now(void);
uint32_t bsp_ms(void);
enum { BSP_STATUS_CAPACITY = 128 };
typedef struct {
    uint64_t first;
    uint64_t offset_sum;
    uint32_t last_offset;
    uint16_t count;
    uint8_t pending;
} BspStatusBatch;
void bsp_status_from_isr(uint64_t at, void *wake);
void bsp_status_take(BspStatusBatch *);
void bsp_status_done(void);
void bsp_drop_rx(uint32_t bytes);
uint64_t metrics_now_us(void *);
void metrics_stack_paint(void);
void metrics_tick(void);
void bsp_uart_start(char const *);
void bsp_probe(unsigned, bool);
bool bsp_lid(void);
void bsp_lid_led(bool);
void bsp_i2c_begin(BspI2c *, uint8_t);
int bsp_i2c_step(BspI2c *);
void bsp_i2c_release(void);
void bsp_adc_start(void);
bool bsp_adc_read(uint16_t *);
void bsp_spi_begin(BspSpi *, uint8_t, uint32_t, uint8_t const *, uint8_t *, uint16_t);
int bsp_spi_step(BspSpi *);
void bsp_spi_cancel(void);
void bsp_phase(void);
uint64_t bsp_busy(uint64_t);
uint32_t bsp_rx(void);
uint32_t bsp_rx_dropped(void);
uint32_t bsp_rx_ore(void);
uint32_t bsp_event_dropped(void);
uint32_t bsp_text_dropped(void);
uint32_t bsp_heap_attempts(void);
void bsp_drop_text(void);
uint32_t bsp_stack(void);
void bsp_tasks_begin(void);
bool bsp_tasks_line(unsigned, Text *);
bool bsp_qstat_line(unsigned, Text *);
char const *bsp_build(void);
uint32_t bsp_tick_hz(void);
void bsp_register(void *, unsigned, unsigned);
_Noreturn void bsp_fatal(char const *, int);
#ifdef LR5_POWER_CUT
_Noreturn void bsp_power_cut(void);
#endif
uint32_t rtos_lock(void);
void rtos_unlock(uint32_t);
void rtos_mask_start(void);
void rtos_deferred_poll(void);
void rtos_irq_enter(void);
void rtos_irq_exit(void);
void rtos_trace_in(void *);
void rtos_trace_out(void *);
void rtos_trace_queue(void const *, uint32_t);
bool rtos_running(void);
void rtos_tick(void);
#endif
