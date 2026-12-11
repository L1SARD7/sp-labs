#include "board_stm32.h"

void HAL_UART_MspInit(UART_HandleTypeDef *uart)
{
    if (uart->Instance == USART2) {
        __HAL_RCC_GPIOA_CLK_ENABLE();
        __HAL_RCC_USART2_CLK_ENABLE();
        GPIO_InitTypeDef pins = {
            .Pin = VCP_PINS, .Mode = GPIO_MODE_AF_PP, .Speed = GPIO_SPEED_FREQ_LOW,
            .Alternate = VCP_AF,
        };
        HAL_GPIO_Init(VCP_GPIO, &pins);
    }
}

void HAL_I2C_MspInit(I2C_HandleTypeDef *i2c)
{
    if (i2c->Instance == I2C1) {
        __HAL_RCC_GPIOB_CLK_ENABLE();
        __HAL_RCC_I2C1_CLK_ENABLE();
        GPIO_InitTypeDef pins = {
            .Pin = I2C_SCL | I2C_SDA, .Mode = GPIO_MODE_AF_OD, .Speed = GPIO_SPEED_FREQ_LOW,
            .Alternate = I2C_AF,
        };
        HAL_GPIO_Init(I2C_GPIO, &pins);
    }
}

void HAL_I2C_MspDeInit(I2C_HandleTypeDef *i2c)
{
    if (i2c->Instance == I2C1) {
        HAL_GPIO_DeInit(I2C_GPIO, I2C_SCL | I2C_SDA);
        __HAL_RCC_I2C1_CLK_DISABLE();
    }
}

void HAL_ADC_MspInit(ADC_HandleTypeDef *adc)
{
    if (adc->Instance == ADC1) {
        __HAL_RCC_GPIOA_CLK_ENABLE();
        __HAL_RCC_ADC_CLK_ENABLE();
        GPIO_InitTypeDef pin = {.Pin = ADC_NTC, .Mode = GPIO_MODE_ANALOG};
        HAL_GPIO_Init(ADC_GPIO, &pin);
    }
}

void HAL_SPI_MspInit(SPI_HandleTypeDef *spi)
{
    if (spi->Instance == SPI1) {
        __HAL_RCC_GPIOB_CLK_ENABLE();
        __HAL_RCC_SPI1_CLK_ENABLE();
        GPIO_InitTypeDef pins = {
            .Pin = FLASH_SPI_PINS, .Mode = GPIO_MODE_AF_PP, .Speed = GPIO_SPEED_FREQ_HIGH,
            .Alternate = FLASH_SPI_AF,
        };
        HAL_GPIO_Init(FLASH_GPIO, &pins);
    }
}
