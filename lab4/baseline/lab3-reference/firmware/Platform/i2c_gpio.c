#include "i2c_gpio.h"
#include "board_stm32.h"

enum { I2C_HALF_PERIOD_US = 6, I2C_STRETCH_TIMEOUT_MS = 2 };

static void delay_half_period(void)
{
    // SysTick рахує вниз. Це залишає HAL_GetTick і системні таймаути активними.
    const uint32_t period = SysTick->LOAD + 1U;
    const uint32_t cycles = (SystemCoreClock / 1000000U) * I2C_HALF_PERIOD_US;
    const uint32_t start = SysTick->VAL;
    uint32_t elapsed;
    do {
        const uint32_t now = SysTick->VAL;
        elapsed = start >= now ? start - now : start + period - now;
    } while (elapsed < cycles);
}

static void line(unsigned bit, bool released)
{
    /* The output latch stays at zero. Input mode lets the pull-ups raise the wire. */
    const unsigned shift = 2U * bit;
    const uint32_t mode = released ? 0U : (1UL << shift);
    MODIFY_REG(I2C_GPIO->MODER, 3UL << shift, mode);
}

static bool input(uint16_t pin)
{
    return HAL_GPIO_ReadPin(I2C_GPIO, pin) == GPIO_PIN_SET;
}

static IoStatus clock_high(void)
{
    const uint32_t start = HAL_GetTick();
    line(I2C_SCL_BIT, true);
    while (!input(I2C_SCL)) {
        if (HAL_GetTick() - start >= I2C_STRETCH_TIMEOUT_MS) {
            return IO_TIMEOUT;
        }
    }
    return IO_OK;
}

static IoStatus start_condition(void)
{
    line(I2C_SDA_BIT, true);
    delay_half_period();
    const IoStatus status = clock_high();
    if (status != IO_OK) {
        return status;
    }
    delay_half_period();
    if (!input(I2C_SDA)) {
        return IO_BUS;
    }
    line(I2C_SDA_BIT, false);
    delay_half_period();
    line(I2C_SCL_BIT, false);
    return IO_OK;
}

static IoStatus stop_condition(void)
{
    line(I2C_SCL_BIT, false);
    line(I2C_SDA_BIT, false);
    delay_half_period();
    const IoStatus status = clock_high();
    delay_half_period();
    line(I2C_SDA_BIT, true);
    delay_half_period();
    return status;
}

static IoStatus clock_bit(bool out, bool *in)
{
    line(I2C_SDA_BIT, out);
    delay_half_period();
    const IoStatus status = clock_high();
    if (status != IO_OK) {
        line(I2C_SCL_BIT, false);
        return status;
    }
    delay_half_period();
    *in = input(I2C_SDA);
    line(I2C_SCL_BIT, false);
    return IO_OK;
}

static IoStatus write_byte(uint8_t byte)
{
    bool input_bit;
    for (uint8_t mask = 0x80U; mask != 0U; mask >>= 1) {
        const IoStatus status = clock_bit((byte & mask) != 0, &input_bit);
        if (status != IO_OK) {
            return status;
        }
    }
    const IoStatus status = clock_bit(true, &input_bit);
    return status == IO_OK && input_bit ? IO_NACK : status;
}

static IoStatus read_byte(uint8_t *data, bool last)
{
    uint8_t byte = 0;
    bool input_bit;
    for (unsigned i = 0; i < 8; ++i) {
        const IoStatus status = clock_bit(true, &input_bit);
        if (status != IO_OK) {
            return status;
        }
        byte = (uint8_t)((byte << 1) | input_bit);
    }
    // Для останнього байта майстер передає NACK і завершує читання.
    const IoStatus status = clock_bit(last, &input_bit);
    if (status == IO_OK) {
        *data = byte;
    }
    return status;
}

IoStatus i2c_gpio_start(void)
{
    __HAL_RCC_GPIOB_CLK_ENABLE();
    GPIO_InitTypeDef pins = {
        .Pin = I2C_SDA | I2C_SCL,
        .Mode = GPIO_MODE_INPUT,
        .Pull = GPIO_PULLUP,
    };
    HAL_GPIO_Init(I2C_GPIO, &pins);
    HAL_GPIO_WritePin(I2C_GPIO, I2C_SDA | I2C_SCL, GPIO_PIN_RESET);
    CLEAR_BIT(I2C_GPIO->OTYPER, I2C_SDA | I2C_SCL);

    IoStatus status = clock_high();
    if (status != IO_OK) {
        return status;
    }
    delay_half_period();
    if (input(I2C_SDA)) {
        return IO_OK;
    }

    /* Release a slave left mid-byte before issuing the STOP. */
    for (unsigned i = 0; i < 9 && !input(I2C_SDA); ++i) {
        line(I2C_SCL_BIT, false);
        delay_half_period();
        status = clock_high();
        if (status != IO_OK) {
            return status;
        }
        delay_half_period();
    }
    status = stop_condition();
    if (status != IO_OK) {
        return status;
    }
    return input(I2C_SDA) ? IO_OK : IO_BUS;
}

static IoStatus set_pointer(uint8_t address, uint8_t reg)
{
    IoStatus status = start_condition();
    if (status == IO_OK) {
        status = write_byte((uint8_t)(address << 1));
    }
    if (status == IO_OK) {
        status = write_byte(reg);
    }
    return status;
}

IoStatus i2c_gpio_read(uint8_t address, uint8_t reg, uint8_t *bytes, size_t length)
{
    IoStatus status = set_pointer(address, reg);
    if (status == IO_OK) {
        status = start_condition();
    }
    if (status == IO_OK) {
        status = write_byte((uint8_t)((address << 1) | 1U));
    }
    for (size_t i = 0; i < length && status == IO_OK; ++i) {
        status = read_byte(bytes + i, i + 1U == length);
    }
    const IoStatus stopped = stop_condition();
    return status == IO_OK ? stopped : status;
}

IoStatus i2c_gpio_write(uint8_t address, uint8_t reg, uint8_t value)
{
    IoStatus status = set_pointer(address, reg);
    if (status == IO_OK) {
        status = write_byte(value);
    }
    const IoStatus stopped = stop_condition();
    return status == IO_OK ? stopped : status;
}
