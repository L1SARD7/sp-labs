/* Applied only to the power-cut Logger translation unit. */
#include "bsp.h"
_Noreturn void lr5_powercut_reset(void);
#define bsp_power_cut lr5_powercut_reset
