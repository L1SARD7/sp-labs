/* Drivers validate their domains. Avoid shared newlib errno and stdio state. */
extern float __ieee754_logf(float);
extern float __ieee754_sqrtf(float);
float logf(float x) { return __ieee754_logf(x); }
float sqrtf(float x) { return __ieee754_sqrtf(x); }
