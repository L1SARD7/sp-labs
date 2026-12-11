#define ntc_convert ntc_fixed
#include "../../firmware/Devices/ntc.c"
#include "../../firmware/Devices/mpu6050.c"
uint32_t norm_fixed(uint32_t n){return norm_integer(n);}
