#include "app.h"

#include <stdbool.h>
#include <stdio.h>

#define STATUS_INTERVAL_MS 1000U
#define BUTTON_DEBOUNCE_MS 30U
#define MPU_ADDRESS 0x68U
#define MPU_WHO_AM_I 0x75U
#define HAL_TIMEOUT_MS 30U

// newlib викликає _write(), коли printf() надсилає текст у stdout.
int _write(int file, char *text, int length)
{
    (void)file;
    if (length <= 0) {
        return length;
    }

    return HAL_UART_Transmit(&huart2, (uint8_t *)text, (uint16_t)length,
                             HAL_TIMEOUT_MS) == HAL_OK ? length : -1;
}

static const char *status_text(HAL_StatusTypeDef status)
{
    switch (status) {
    case HAL_OK:
        return "OK";
    case HAL_ERROR:
        return "ERROR";
    case HAL_BUSY:
        return "BUSY";
    case HAL_TIMEOUT:
        return "TIMEOUT";
    default:
        return "UNKNOWN";
    }
}

static void check_mpu(void)
{
    // HAL приймає адресу у старших семи бітах адресного байта I2C.
    const uint16_t address = MPU_ADDRESS << 1;
    HAL_StatusTypeDef status = HAL_I2C_IsDeviceReady(&hi2c1, address, 2, HAL_TIMEOUT_MS);
    if (status != HAL_OK) {
        printf("MPU-6050: no ACK at 0x%02X (%s)\r\n", MPU_ADDRESS, status_text(status));
        return;
    }

    uint8_t id = 0;
    status = HAL_I2C_Mem_Read(&hi2c1, address, MPU_WHO_AM_I, I2C_MEMADD_SIZE_8BIT,
                             &id, 1, HAL_TIMEOUT_MS);
    if (status == HAL_OK) {
        printf("MPU-6050: ACK 0x%02X, WHO_AM_I=0x%02X (%s)\r\n",
               MPU_ADDRESS, (unsigned)id, id == MPU_ADDRESS ? "OK" : "unexpected ID");
    } else {
        printf("MPU-6050: WHO_AM_I read %s\r\n", status_text(status));
    }
}

static HAL_StatusTypeDef read_adc(uint32_t *value)
{
    HAL_StatusTypeDef status = HAL_ADC_Start(&hadc1);
    if (status != HAL_OK) {
        return status;
    }

    status = HAL_ADC_PollForConversion(&hadc1, HAL_TIMEOUT_MS);
    if (status == HAL_OK) {
        *value = HAL_ADC_GetValue(&hadc1);
    }

    HAL_StatusTypeDef stop_status = HAL_ADC_Stop(&hadc1);
    return status == HAL_OK ? stop_status : status;
}

static bool button_pressed(void)
{
    return HAL_GPIO_ReadPin(BUTTON_PORT, BUTTON_PIN) == GPIO_PIN_RESET;
}

void Lab_Run(HAL_StatusTypeDef i2c_status, HAL_StatusTypeDef adc_status)
{
    setvbuf(stdout, NULL, _IONBF, 0);
    printf("hello from STM32\r\n");
    printf("USART2 115200 8N1 | HCLK=%lu Hz\r\n", (unsigned long)HAL_RCC_GetHCLKFreq());
    printf("I2C1 init: %s | ADC1 init: %s\r\n", status_text(i2c_status), status_text(adc_status));

    if (i2c_status == HAL_OK) {
        HAL_Delay(100);
        check_mpu();
    }

    uint32_t last_report = HAL_GetTick();
    uint32_t button_changed_at = last_report;
    unsigned long tick = 0;
    bool raw_pressed = button_pressed();
    bool stable_pressed = raw_pressed;
    HAL_GPIO_WritePin(LED_PORT, LED_PIN, stable_pressed ? GPIO_PIN_SET : GPIO_PIN_RESET);

    for (;;) {
        uint32_t now = HAL_GetTick();
        bool pressed = button_pressed();

        if (pressed != raw_pressed) {
            raw_pressed = pressed;
            button_changed_at = now;
        }
        if (stable_pressed != raw_pressed && now - button_changed_at >= BUTTON_DEBOUNCE_MS) {
            stable_pressed = raw_pressed;
            HAL_GPIO_WritePin(LED_PORT, LED_PIN, stable_pressed ? GPIO_PIN_SET : GPIO_PIN_RESET);
            printf("button=%s\r\n", stable_pressed ? "pressed" : "released");
        }

        if (now - last_report >= STATUS_INTERVAL_MS) {
            last_report = now;
            ++tick;

            uint32_t value = 0;
            HAL_StatusTypeDef status = adc_status == HAL_OK ? read_adc(&value) : adc_status;
            if (status == HAL_OK) {
                printf("tick %lu | ADC=%lu\r\n", tick, (unsigned long)value);
            } else {
                printf("tick %lu | ADC %s\r\n", tick, status_text(status));
            }
        }

        HAL_Delay(1);
    }
}
