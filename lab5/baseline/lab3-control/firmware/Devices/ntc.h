#ifndef LR2_NTC_H
#define LR2_NTC_H
#include "transport.h"

enum { NTC_ADC_MAX = 4095, NTC_BETA_K = 3977 };
IoStatus ntc_convert(uint16_t raw, int16_t *temperature_c10);

#endif
