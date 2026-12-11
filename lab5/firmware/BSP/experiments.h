#ifndef LR5_EXPERIMENTS_H
#define LR5_EXPERIMENTS_H
#include <stdint.h>
enum {
    XP_OWNER = 1,
    XP_MUTEX,
    XP_LOGGER_BLOCK,
    XP_BUS_BLOCK,
    XP_CHUNKS,
    XP_LONG_RTC,
    XP_CONTROLLER_CHUNKS,
    XP_CONTROLLER_RTC,
    XP_QUEUE_STRICT,
    XP_QUEUE_MARGIN,
    XP_POOL_STRICT,
    XP_POOL_MARGIN,
    XP_STARVE,
    XP_STACK
};
void bsp_xp_init(void);
void bsp_xp_medium(void);
void bsp_xp_bad_write(void);
uint32_t bsp_xp_bad_read(uint32_t *);
void bsp_xp_burst(unsigned);
void bsp_xp_counts(uint32_t *, uint32_t *);
void bsp_xp_tick(void *);
#endif
