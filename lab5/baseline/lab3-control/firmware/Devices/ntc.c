#include "ntc.h"
#include <math.h>

IoStatus ntc_convert(uint16_t raw, int16_t *temperature_c10)
{
    // 3V3 → 10 кОм → ADC → NTC 10 кОм → GND.
    if (raw == 0U || raw >= NTC_ADC_MAX) {
        return IO_RANGE;
    }
    const float ratio = (float)raw / (float)(NTC_ADC_MAX - raw);
    const float celsius = (1.0f / ((1.0f / 298.15f) + logf(ratio) / NTC_BETA_K)) - 273.15f;
    if (celsius < -40.0f || celsius > 125.0f) {
        return IO_RANGE;
    }
    const float scaled = celsius * 10.0f;
    *temperature_c10 = (int16_t)(scaled + (scaled < 0 ? -0.5f : 0.5f));
    return IO_OK;
}
