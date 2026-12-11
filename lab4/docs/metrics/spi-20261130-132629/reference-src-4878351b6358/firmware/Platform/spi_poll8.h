#ifndef LR4_SPI_POLL8_H
#define LR4_SPI_POLL8_H
#include "stm32c0xx_hal.h"
#include "transport.h"
IoStatus spi_poll8(SPI_TypeDef *spi,const uint8_t *out,uint8_t *in,size_t length,uint32_t timeout_ms);
#endif
