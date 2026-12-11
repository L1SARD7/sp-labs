#include "snapshot.h"
#include <assert.h>
#include <string.h>

static uint8_t bytes[8192];
static bool enabled;
static IoStatus exchange(void *p,const uint8_t *tx,uint8_t *rx,size_t n) {
    (void)p;memset(rx,0,n);
    if(tx[0]==0x06) { enabled=true;return IO_OK; }
    if(tx[0]==0x05) { return IO_OK; }
    assert(n>=4);
    uint32_t address=((uint32_t)tx[1]<<16)|((uint32_t)tx[2]<<8)|tx[3];
    assert(address>=SNAPSHOT_BASE && address-SNAPSHOT_BASE<sizeof(bytes));
    unsigned offset=address-SNAPSHOT_BASE;
    if(tx[0]==0x03) { assert(offset+n-4<=sizeof(bytes));memcpy(rx+4,bytes+offset,n-4); }
    else if(tx[0]==0x20) { assert(enabled);memset(bytes+(offset&~4095U),255,4096);enabled=false; }
    else if(tx[0]==0x02) { assert(enabled);for(unsigned i=4;i<n;i++) bytes[offset+i-4]&=tx[i];enabled=false; }
    else assert(!"unexpected opcode");
    return IO_OK;
}
static uint32_t millis(void *p) { (void)p;return 0; }
static void delay(void *p,uint32_t ms) { (void)p;(void)ms; }
int main(void) {
    memset(bytes,255,sizeof(bytes));
    SpiBus bus={NULL,exchange,millis,delay};
    Snapshot frozen={.active=-1};Journal live; journal_clear(&live);
    journal_append(&live,10,EVENT_IMPACT,2200);
    snapshot_prepare(&frozen,&live);
    journal_append(&live,20,EVENT_LID,1); /* Producer continues during Flash. */
    assert(snapshot_commit(&frozen,&bus)==IO_OK);
    assert(frozen.generation==1 && frozen.last_count==1 && live.count==2);
    Snapshot scanned={0};assert(snapshot_scan(&scanned,&bus)==IO_OK);
    assert(scanned.generation==1 && scanned.last_count==1);
    assert(snapshot_save(&frozen,&bus,&live)==IO_OK);
    assert(frozen.generation==2 && frozen.last_count==2);
    assert(snapshot_scan(&scanned,&bus)==IO_OK && scanned.generation==2 && scanned.last_count==2);
    return 0;
}
