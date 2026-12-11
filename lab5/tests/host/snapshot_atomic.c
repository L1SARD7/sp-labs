#include "app.h"
#include <assert.h>
#include <string.h>
#include <stdio.h>
int main(void){Journal j={0};uint8_t old[SNAP_BYTES],next[SNAP_BYTES],torn[SNAP_BYTES];assert(crc32_bytes((uint8_t const *)"123456789",9)==0xCBF43926);for(unsigned i=0;i<40;++i)journal_append(&j,i,EVENT_LID,1);image_prepare(old,&j,7);put_u32(old+SNAP_COMMIT,0xA53CC35A);assert(image_valid(old));journal_append(&j,41,EVENT_IMPACT,2200);image_prepare(next,&j,8);put_u32(next+SNAP_COMMIT,0xA53CC35A);assert(image_valid(next));for(unsigned cut=0;cut<=SNAP_BYTES;++cut){memset(torn,255,sizeof(torn));memcpy(torn,next,cut);assert(image_valid(old));assert(image_valid(torn)==(cut==SNAP_BYTES));}for(unsigned i=0;i<SNAP_BYTES;++i)for(unsigned b=0;b<8;++b){memcpy(torn,next,sizeof(torn));torn[i]^=1U<<b;assert(!image_valid(torn));}puts("HOST snapshot PASS: 793 interrupted prefixes, 6336 corrupted images; previous bank valid.");}
