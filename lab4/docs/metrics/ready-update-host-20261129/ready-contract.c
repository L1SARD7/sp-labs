#include <stdint.h>
#include <assert.h>
#include <stdio.h>
#define configMAX_PRIORITIES 5
#define configASSERT(x) assert(x)
#include "rtos_ready.h"
int main(void) {
 for(uint32_t mask=1;mask<32;++mask) {
  volatile uint32_t bits=mask;unsigned selected;
  portGET_HIGHEST_PRIORITY(selected,bits);
  assert(bits==mask);assert(mask&(1U<<selected));
  for(unsigned i=selected+1;i<5;++i)assert(!(mask&(1U<<i)));
  for(unsigned p=0;p<5;++p) {
   uint32_t saved=bits;portRECORD_READY_PRIORITY(p,bits);
   assert((bits&(1U<<p)) && (bits&saved)==saved);
   portRESET_READY_PRIORITY(p,bits);
   assert(!(bits&(1U<<p)));assert((bits&~(1U<<p))==(saved&~(1U<<p)));
   bits=mask;
  }
 }
 puts("HOST_READY_BITMAP_CONTRACT PASS: all31 nonempty sets; higher-first selection preserves bits; add/remove preserve unrelated priorities.");
}
