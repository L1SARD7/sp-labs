#include "board_stm32.h"
#include "bsp.h"
#include <string.h>
enum { START = 1, WRITE, READ, READ_LAST, STOP };
/* Bounded electrical setup/hold; device-ready waits resume on QTimeEvt. */
static void half(void) {
    uint32_t start = SysTick->VAL, period = SysTick->LOAD + 1U;
    /* Fixed 48 MHz board, same 6 us hold without a software divide per edge. */
    uint32_t const cycles = 48U * 6U;
    uint32_t elapsed;
    do {
        uint32_t v = SysTick->VAL;
        elapsed = start >= v ? start - v : start + period - v;
    } while (elapsed < cycles);
}
static void line(unsigned bit, bool release) {
    unsigned shift = 2U * bit;
    MODIFY_REG(I2C_GPIO->MODER, 3UL << shift, release ? 0U : 1UL << shift);
}
static bool input(uint16_t p) { return (I2C_GPIO->IDR & p) != 0; }
void bsp_i2c_release(void) {
    line(I2C_SDA_BIT, true);
    line(I2C_SCL_BIT, true);
}
static void add(BspI2c *t, uint8_t op, uint8_t b) {
    t->op[t->count] = op;
    t->value[t->count++] = b;
}
static void pointer(BspI2c *t, uint8_t r) {
    add(t, START, 0);
    add(t, WRITE, 0xD0);
    add(t, WRITE, r);
}
static void write_reg(BspI2c *t, uint8_t r, uint8_t b) {
    pointer(t, r);
    add(t, WRITE, b);
    add(t, STOP, 0);
}
void bsp_i2c_begin(BspI2c *t, uint8_t op) {
    *t = (BspI2c){.status = IO_OK};
    if (op == 0) {
        pointer(t, 0x75);
        add(t, START, 0);
        add(t, WRITE, 0xD1);
        add(t, READ_LAST, 0);
        add(t, STOP, 0);
        write_reg(t, 0x6B, 0);
        write_reg(t, 0x1C, 8);
    } else {
        pointer(t, 0x3B);
        add(t, START, 0);
        add(t, WRITE, 0xD1);
        for (unsigned i = 0; i < 6; ++i)
            add(t, i == 5 ? READ_LAST : READ, 0);
        add(t, STOP, 0);
    }
}
static bool high(BspI2c *t) {
    line(I2C_SCL_BIT, true);
    if (input(I2C_SCL)) {
        t->stretching = false;
        return true;
    }
    uint32_t at = bsp_ms();
    if (!t->stretching) {
        t->stretch = at + 2U;
        t->stretching = true;
    }
    if ((int32_t)(at - t->stretch) >= 0)
        t->status = IO_TIMEOUT;
    return false;
}
int bsp_i2c_step(BspI2c *t) {
    /* A bounded group avoids one QP/RTOS round trip for every I2C byte.
     * All electrical holds and WAIT/error resumptions stay unchanged. */
    unsigned budget = 4;
    do {
        if (t->status != IO_OK || t->index == t->count) {
            bsp_i2c_release();
            return BSP_DONE;
        }
        uint8_t op = t->op[t->index];
        if (op == START) {
            if (!t->phase) {
                line(I2C_SDA_BIT, true);
                half();
                t->phase = 1;
            }
            if (!high(t))
                goto wait;
            half();
            if (!input(I2C_SDA)) {
                t->status = IO_BUS;
                goto wait;
            }
            line(I2C_SDA_BIT, false);
            half();
            line(I2C_SCL_BIT, false);
        } else if (op == STOP) {
            if (!t->phase) {
                line(I2C_SDA_BIT, false);
                half();
                t->phase = 1;
            }
            if (!high(t))
                goto wait;
            half();
            line(I2C_SDA_BIT, true);
            half();
        } else {
            for (; t->bit < 9; ++t->bit) {
                if (!t->phase) {
                    bool out = op == WRITE ? (t->bit == 8 || (t->value[t->index] & (0x80U >> t->bit)))
                                           : (t->bit < 8 || op == READ_LAST);
                    line(I2C_SDA_BIT, out);
                    half();
                    t->phase = 1;
                }
                if (!high(t))
                    goto wait;
                half();
                bool value = input(I2C_SDA);
                line(I2C_SCL_BIT, false);
                t->phase = 0;
                if (op == WRITE) {
                    if (t->bit == 8 && value) {
                        t->status = IO_NACK;
                        goto wait;
                    }
                } else if (t->bit < 8)
                    t->byte = (t->byte << 1) | value;
            }
            if (op != WRITE && t->used < sizeof(t->data))
                t->data[t->used++] = t->byte;
        }
        ++t->index;
        t->phase = t->bit = t->byte = 0;
    } while (--budget && t->index < t->count);
    return t->index == t->count ? BSP_DONE : BSP_MORE;
wait:
    if (t->status != IO_OK) {
        bsp_i2c_release();
        return BSP_DONE;
    }
    return BSP_WAIT;
}
void bsp_spi_cancel(void) { HAL_GPIO_WritePin(FLASH_GPIO, FLASH_CS, GPIO_PIN_SET); }
void bsp_spi_begin(BspSpi *t, uint8_t op, uint32_t addr, uint8_t const *out, uint8_t *in,
                   uint16_t n) {
    *t = (BspSpi){.prefix = {op, addr >> 16, addr >> 8, addr},
                  .prefix_n = (op == 3 || op == 2 || op == 0x20) ? 4 : 1,
                  .length = n,
                  .out = out,
                  .in = in,
                  .progress = (uint32_t)bsp_now(),
                  .status = IO_OK};
    SET_BIT(SPI1->CR1, SPI_CR1_SPE);
    HAL_GPIO_WritePin(FLASH_GPIO, FLASH_CS, GPIO_PIN_RESET);
}
int bsp_spi_step(BspSpi *t) {
    for (unsigned budget = 0; budget < 16; ++budget) {
        uint32_t sr = SPI1->SR;
        if (sr & (SPI_SR_MODF | SPI_SR_OVR)) {
            t->status = IO_BUS;
            break;
        }
        if (t->pending) {
            if (!(sr & SPI_SR_RXNE))
                goto waiting;
            uint8_t b = *(volatile uint8_t *)&SPI1->DR;
            if (t->index >= t->prefix_n && t->in)
                t->in[t->index - t->prefix_n] = b;
            ++t->index;
            t->pending = false;
            t->progress = (uint32_t)bsp_now();
        }
        if (t->index == t->prefix_n + t->length) {
            if (sr & SPI_SR_BSY)
                goto waiting;
            bsp_spi_cancel();
            return BSP_DONE;
        }
        if (!(sr & SPI_SR_TXE))
            goto waiting;
        uint8_t b = t->index < t->prefix_n ? t->prefix[t->index]
                    : t->out               ? t->out[t->index - t->prefix_n]
                                           : 255;
        *(volatile uint8_t *)&SPI1->DR = b;
        t->pending = true;
        for (unsigned i = 0; i < 4; ++i)
            half();
    }
    if (t->status == IO_OK)
        return BSP_MORE;
    bsp_spi_cancel();
    return BSP_DONE;
waiting:
    if ((uint32_t)((uint32_t)bsp_now() - t->progress) >= 15000U) {
        t->status = IO_TIMEOUT;
        bsp_spi_cancel();
        return BSP_DONE;
    }
    return BSP_WAIT;
}
