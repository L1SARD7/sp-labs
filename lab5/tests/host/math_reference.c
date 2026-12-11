#include <math.h>
#include <stdint.h>
#define ntc_convert ntc_ref
#include "../../baseline/lab4-reference/firmware/Devices/ntc.c"
uint32_t norm_ref(uint32_t n){return (uint32_t)(sqrtf((float)n)+0.5f);}
int *__errno(void){static int word;return &word;}
