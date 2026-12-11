#ifndef LAB1_APP_H
#define LAB1_APP_H

#include "stm32c0xx_hal.h"

extern ADC_HandleTypeDef hadc1;
extern I2C_HandleTypeDef hi2c1;
extern UART_HandleTypeDef huart2;

#define BUTTON_PORT GPIOA
#define BUTTON_PIN GPIO_PIN_1
#define LED_PORT GPIOA
#define LED_PIN GPIO_PIN_5

void Lab_Run(HAL_StatusTypeDef i2c_status, HAL_StatusTypeDef adc_status);
void Error_Handler(void);

#endif
