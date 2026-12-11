#include "app.h"

ADC_HandleTypeDef hadc1;
I2C_HandleTypeDef hi2c1;
UART_HandleTypeDef huart2;

static void SystemClock_Config(void)
{
    RCC_OscInitTypeDef oscillator = {
        .OscillatorType = RCC_OSCILLATORTYPE_HSI,
        .HSIState = RCC_HSI_ON,
        .HSIDiv = RCC_HSI_DIV1,
        .HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT,
    };
    RCC_ClkInitTypeDef clock = {
        .ClockType = RCC_CLOCKTYPE_SYSCLK | RCC_CLOCKTYPE_HCLK | RCC_CLOCKTYPE_PCLK1,
        .SYSCLKSource = RCC_SYSCLKSOURCE_HSI,
        .SYSCLKDivider = RCC_SYSCLK_DIV1,
        .AHBCLKDivider = RCC_HCLK_DIV1,
        .APB1CLKDivider = RCC_APB1_DIV1,
    };

    // HSI48 тактує ядро, AHB та APB1 на 48 МГц.
    if (HAL_RCC_OscConfig(&oscillator) != HAL_OK ||
        HAL_RCC_ClockConfig(&clock, FLASH_LATENCY_1) != HAL_OK) {
        Error_Handler();
    }
}

static void MX_GPIO_Init(void)
{
    __HAL_RCC_GPIOA_CLK_ENABLE();
    HAL_GPIO_WritePin(LED_PORT, LED_PIN, GPIO_PIN_RESET);

    GPIO_InitTypeDef gpio = {
        .Pin = LED_PIN,
        .Mode = GPIO_MODE_OUTPUT_PP,
        .Pull = GPIO_NOPULL,
        .Speed = GPIO_SPEED_FREQ_LOW,
    };
    HAL_GPIO_Init(LED_PORT, &gpio);

    gpio.Pin = BUTTON_PIN;
    gpio.Mode = GPIO_MODE_INPUT;
    gpio.Pull = GPIO_PULLUP;
    HAL_GPIO_Init(BUTTON_PORT, &gpio);
}

static HAL_StatusTypeDef MX_USART2_UART_Init(void)
{
    huart2.Instance = USART2;
    huart2.Init = (UART_InitTypeDef) {
        .BaudRate = 115200,
        .WordLength = UART_WORDLENGTH_8B,
        .StopBits = UART_STOPBITS_1,
        .Parity = UART_PARITY_NONE,
        .Mode = UART_MODE_TX_RX,
        .HwFlowCtl = UART_HWCONTROL_NONE,
        .OverSampling = UART_OVERSAMPLING_16,
        .OneBitSampling = UART_ONE_BIT_SAMPLE_DISABLE,
        .ClockPrescaler = UART_PRESCALER_DIV1,
    };
    huart2.AdvancedInit.AdvFeatureInit = UART_ADVFEATURE_NO_INIT;
    return HAL_UART_Init(&huart2);
}

static HAL_StatusTypeDef MX_I2C1_Init(void)
{
    hi2c1.Instance = I2C1;
    hi2c1.Init = (I2C_InitTypeDef) {
        // Значення CubeMX для I2C Standard Mode з PCLK1 = 48 МГц.
        .Timing = 0x20303E5D,
        .AddressingMode = I2C_ADDRESSINGMODE_7BIT,
        .DualAddressMode = I2C_DUALADDRESS_DISABLE,
        .OwnAddress2Masks = I2C_OA2_NOMASK,
        .GeneralCallMode = I2C_GENERALCALL_DISABLE,
        .NoStretchMode = I2C_NOSTRETCH_DISABLE,
    };

    HAL_StatusTypeDef status = HAL_I2C_Init(&hi2c1);
    if (status == HAL_OK) {
        status = HAL_I2CEx_ConfigAnalogFilter(&hi2c1, I2C_ANALOGFILTER_ENABLE);
    }
    return status;
}

static HAL_StatusTypeDef MX_ADC1_Init(void)
{
    hadc1.Instance = ADC1;
    hadc1.Init = (ADC_InitTypeDef) {
        .ClockPrescaler = ADC_CLOCK_SYNC_PCLK_DIV4,
        .Resolution = ADC_RESOLUTION_12B,
        .DataAlign = ADC_DATAALIGN_RIGHT,
        .ScanConvMode = ADC_SCAN_SEQ_FIXED,
        .EOCSelection = ADC_EOC_SINGLE_CONV,
        .NbrOfConversion = 1,
        .ExternalTrigConv = ADC_SOFTWARE_START,
        .ExternalTrigConvEdge = ADC_EXTERNALTRIGCONVEDGE_NONE,
        .Overrun = ADC_OVR_DATA_PRESERVED,
        .SamplingTimeCommon1 = ADC_SAMPLETIME_39CYCLES_5,
        .SamplingTimeCommon2 = ADC_SAMPLETIME_39CYCLES_5,
        .TriggerFrequencyMode = ADC_TRIGGER_FREQ_HIGH,
    };

    HAL_StatusTypeDef status = HAL_ADC_Init(&hadc1);
    if (status == HAL_OK) {
        ADC_ChannelConfTypeDef channel = {
            .Channel = ADC_CHANNEL_0,
            .Rank = ADC_RANK_CHANNEL_NUMBER,
            .SamplingTime = ADC_SAMPLINGTIME_COMMON_1,
        };
        status = HAL_ADC_ConfigChannel(&hadc1, &channel);
    }
    return status;
}

int main(void)
{
    if (HAL_Init() != HAL_OK) {
        Error_Handler();
    }
    SystemClock_Config();
    MX_GPIO_Init();
    if (MX_USART2_UART_Init() != HAL_OK) {
        Error_Handler();
    }

    HAL_StatusTypeDef i2c_status = MX_I2C1_Init();
    HAL_StatusTypeDef adc_status = MX_ADC1_Init();
    Lab_Run(i2c_status, adc_status);
    Error_Handler();
}

void SysTick_Handler(void)
{
    HAL_IncTick();
}

void Error_Handler(void)
{
    __disable_irq();
    for (;;) {
        __NOP();
    }
}
