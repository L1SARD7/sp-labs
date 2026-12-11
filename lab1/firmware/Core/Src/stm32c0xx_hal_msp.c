#include "app.h"

void HAL_UART_MspInit(UART_HandleTypeDef *uart)
{
    if (uart->Instance == USART2) {
        __HAL_RCC_GPIOA_CLK_ENABLE();
        __HAL_RCC_USART2_CLK_ENABLE();

        GPIO_InitTypeDef pins = {
            .Pin = GPIO_PIN_2 | GPIO_PIN_3,
            .Mode = GPIO_MODE_AF_PP,
            .Pull = GPIO_NOPULL,
            .Speed = GPIO_SPEED_FREQ_LOW,
            .Alternate = GPIO_AF1_USART2,
        };
        HAL_GPIO_Init(GPIOA, &pins);
    }
}

void HAL_I2C_MspInit(I2C_HandleTypeDef *i2c)
{
    if (i2c->Instance == I2C1) {
        __HAL_RCC_GPIOB_CLK_ENABLE();
        __HAL_RCC_I2C1_CLK_ENABLE();

        // Open-drain. На схемі Wokwi лінії підтягнуті до 3,3 В.
        GPIO_InitTypeDef pins = {
            .Pin = GPIO_PIN_8 | GPIO_PIN_9,
            .Mode = GPIO_MODE_AF_OD,
            .Pull = GPIO_NOPULL,
            .Speed = GPIO_SPEED_FREQ_LOW,
            .Alternate = GPIO_AF6_I2C1,
        };
        HAL_GPIO_Init(GPIOB, &pins);
    }
}

void HAL_ADC_MspInit(ADC_HandleTypeDef *adc)
{
    if (adc->Instance == ADC1) {
        __HAL_RCC_GPIOA_CLK_ENABLE();
        __HAL_RCC_ADC_CLK_ENABLE();

        GPIO_InitTypeDef pin = {
            .Pin = GPIO_PIN_0,
            .Mode = GPIO_MODE_ANALOG,
            .Pull = GPIO_NOPULL,
        };
        HAL_GPIO_Init(GPIOA, &pin);
    }
}
