#include "spi_poll8.h"

static IoStatus wait_flag(SPI_TypeDef *spi,uint32_t flag,bool set,uint32_t timeout)
{
    const uint32_t start=HAL_GetTick();
    for(;;) {
        /* Sample the clock before SR. If a task is preempted between these
         * reads, the later SR still observes a byte completed while away.
         * SR-before-clock could timeout using a stale not-ready snapshot. */
        const uint32_t elapsed=(uint32_t)(HAL_GetTick()-start);
        const uint32_t status=spi->SR;
        if(status&(SPI_SR_OVR|SPI_SR_MODF|SPI_SR_FRE)) return IO_BUS;
        /* A preempted task may resume with the byte already complete. Test
         * readiness before the timeout; no unfinished transfer is accepted. */
        if(((status&flag)!=0)==set) return IO_OK;
        if(elapsed>=timeout) return IO_TIMEOUT;
    }
}

IoStatus spi_poll8(SPI_TypeDef *spi,const uint8_t *out,uint8_t *in,size_t length,uint32_t timeout_ms)
{
    if(!length) return IO_OK;
    spi->CR2|=SPI_CR2_FRXTH;
    spi->CR1|=SPI_CR1_SPE;
    for(size_t i=0;i<length;++i) {
        IoStatus status=wait_flag(spi,SPI_SR_TXE,true,timeout_ms);
        if(status!=IO_OK) return status;
        /* The simulator and 8-bit peripheral framing require byte accesses,
         * including multi-byte packets: never pack two frames in DR. */
        *(volatile uint8_t *)&spi->DR=out[i];
        status=wait_flag(spi,SPI_SR_RXNE,true,timeout_ms);
        if(status!=IO_OK) return status;
        in[i]=*(volatile uint8_t *)&spi->DR;
    }
    return wait_flag(spi,SPI_SR_BSY,false,timeout_ms);
}
