#include "board.h"
#include "board_stm32.h"
#include "i2c_gpio.h"
#include <string.h>

#ifndef LAB2_USE_HAL_I2C
#define LAB2_USE_HAL_I2C 0
#endif

enum { BUS_TIMEOUT_MS = 15, UART_TIMEOUT_MS = 50 };

static ADC_HandleTypeDef hadc1;
static I2C_HandleTypeDef hi2c1;
static UART_HandleTypeDef huart2;
static SPI_HandleTypeDef hspi1;

typedef struct {
    bool i2c_ready;
    bool i2c_gpio;
    bool adc_ready;
    bool spi_ready;
} StmBoard;

static StmBoard stm_board;
static void halt(void);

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
        halt();
    }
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

static void init_gpio(void)
{
    __HAL_RCC_GPIOA_CLK_ENABLE();
    __HAL_RCC_GPIOB_CLK_ENABLE();
    HAL_GPIO_WritePin(LID_GPIO, LID_LED | ADC_MARK, GPIO_PIN_RESET);
    HAL_GPIO_WritePin(FLASH_GPIO, FLASH_CS, GPIO_PIN_SET);

    GPIO_InitTypeDef pins = {
        .Pin = LID_LED | ADC_MARK,
        .Mode = GPIO_MODE_OUTPUT_PP,
        .Speed = GPIO_SPEED_FREQ_LOW,
    };
    HAL_GPIO_Init(LID_GPIO, &pins);
    pins.Pin = FLASH_CS;
    HAL_GPIO_Init(FLASH_GPIO, &pins);
    pins.Pin = LID_INPUT;
    pins.Mode = GPIO_MODE_INPUT;
    pins.Pull = GPIO_PULLUP;
    HAL_GPIO_Init(LID_GPIO, &pins);
}

static HAL_StatusTypeDef init_spi1(void)
{
    hspi1.Instance = SPI1;
    hspi1.Init = (SPI_InitTypeDef){
        .Mode = SPI_MODE_MASTER,
        .Direction = SPI_DIRECTION_2LINES,
        .DataSize = SPI_DATASIZE_8BIT,
        .CLKPolarity = SPI_POLARITY_LOW,
        .CLKPhase = SPI_PHASE_1EDGE,
        .NSS = SPI_NSS_SOFT,
        .BaudRatePrescaler = SPI_BAUDRATEPRESCALER_128,
        .FirstBit = SPI_FIRSTBIT_MSB,
        .TIMode = SPI_TIMODE_DISABLE,
        .CRCCalculation = SPI_CRCCALCULATION_DISABLE,
        .CRCPolynomial = 7,
        .CRCLength = SPI_CRC_LENGTH_DATASIZE,
        .NSSPMode = SPI_NSS_PULSE_DISABLE,
    };
    return HAL_SPI_Init(&hspi1);
}

static IoStatus hal_status(HAL_StatusTypeDef status)
{
    if (status == HAL_OK) {
        return IO_OK;
    }
    return status == HAL_TIMEOUT ? IO_TIMEOUT : IO_BUS;
}

static IoStatus i2c_status(HAL_StatusTypeDef status)
{
    if (status == HAL_OK) {
        return IO_OK;
    }
    const uint32_t flags = HAL_I2C_GetError(&hi2c1);
    if ((flags & HAL_I2C_ERROR_AF) != 0) {
        return IO_NACK;
    }
    return (flags & HAL_I2C_ERROR_TIMEOUT) != 0 ? IO_TIMEOUT : hal_status(status);
}

static IoStatus read_registers(void *context, uint8_t address, uint8_t reg,
                               uint8_t *bytes, size_t length)
{
    const StmBoard *board = context;
    if (board->i2c_gpio) {
        return i2c_gpio_read(address, reg, bytes, length);
    }
    if (!board->i2c_ready) {
        return IO_BUS;
    }
    return i2c_status(HAL_I2C_Mem_Read(&hi2c1, (uint16_t)address << 1, reg,
                                      I2C_MEMADD_SIZE_8BIT, bytes, (uint16_t)length,
                                      BUS_TIMEOUT_MS));
}

static IoStatus write_register(void *context, uint8_t address, uint8_t reg, uint8_t value)
{
    const StmBoard *board = context;
    if (board->i2c_gpio) {
        return i2c_gpio_write(address, reg, value);
    }
    if (!board->i2c_ready) {
        return IO_BUS;
    }
    return i2c_status(HAL_I2C_Mem_Write(&hi2c1, (uint16_t)address << 1, reg,
                                       I2C_MEMADD_SIZE_8BIT, &value, 1, BUS_TIMEOUT_MS));
}

static IoStatus start_gpio_i2c(void *context)
{
    StmBoard *board = context;
    if (board->i2c_ready) {
        (void)HAL_I2C_DeInit(&hi2c1);
        board->i2c_ready = false;
    }
    board->i2c_gpio = true;
    return i2c_gpio_start();
}

static IoStatus spi_exchange(void *context, const uint8_t *out, uint8_t *in, size_t length)
{
    const StmBoard *board = context;
    if (!board->spi_ready) {
        return IO_BUS;
    }
    HAL_GPIO_WritePin(FLASH_GPIO, FLASH_CS, GPIO_PIN_RESET);
    HAL_StatusTypeDef status = HAL_OK;
    /* Keep CS asserted while making byte-wide SPI data register accesses. */
    for (size_t i = 0; i < length && status == HAL_OK; ++i) {
        status = HAL_SPI_TransmitReceive(&hspi1, out + i, in + i, 1, BUS_TIMEOUT_MS);
    }
    HAL_GPIO_WritePin(FLASH_GPIO, FLASH_CS, GPIO_PIN_SET);
    return hal_status(status);
}

static IoStatus read_adc(void *context, uint16_t *raw)
{
    const StmBoard *board = context;
    if (!board->adc_ready) {
        return IO_BUS;
    }

    HAL_GPIO_WritePin(ADC_GPIO, ADC_MARK, GPIO_PIN_SET);
    HAL_StatusTypeDef status = HAL_ADC_Start(&hadc1);
    if (status == HAL_OK) {
        status = HAL_ADC_PollForConversion(&hadc1, BUS_TIMEOUT_MS);
        if (status == HAL_OK) {
            *raw = (uint16_t)HAL_ADC_GetValue(&hadc1);
        }
        const HAL_StatusTypeDef stopped = HAL_ADC_Stop(&hadc1);
        if (status == HAL_OK) {
            status = stopped;
        }
    }
    HAL_GPIO_WritePin(ADC_GPIO, ADC_MARK, GPIO_PIN_RESET);
    return hal_status(status);
}

static bool lid_is_open(void *context)
{
    (void)context;
    return HAL_GPIO_ReadPin(LID_GPIO, LID_INPUT) == GPIO_PIN_SET;
}

static void set_lid_led(void *context, bool on)
{
    (void)context;
    HAL_GPIO_WritePin(LID_GPIO, LID_LED, on ? GPIO_PIN_SET : GPIO_PIN_RESET);
}

static uint32_t millis(void *context)
{
    (void)context;
    return HAL_GetTick();
}

static void delay_ms(void *context, uint32_t ms)
{
    (void)context;
    HAL_Delay(ms);
}

static int read_command(void *context)
{
    (void)context;
    uint8_t byte;
    return HAL_UART_Receive(&huart2, &byte, 1, 0) == HAL_OK ? byte : -1;
}

int _write(int file, const char *text, int length)
{
    if ((file != 1 && file != 2) || length < 0 || length > UINT16_MAX) {
        return -1;
    }
    if (length == 0) {
        return 0;
    }
    return HAL_UART_Transmit(&huart2, (const uint8_t *)text, (uint16_t)length,
                             UART_TIMEOUT_MS) == HAL_OK ? length : -1;
}

static void serial_write(void *context, const char *line_text)
{
    (void)context;
    (void)_write(1, line_text, (int)strlen(line_text));
}

static const LabIo lab_io = {
    .context = &stm_board,
    .i2c = {&stm_board, read_registers, write_register},
    .spi = {&stm_board, spi_exchange, millis, delay_ms},
    .millis = millis,
    .delay_ms = delay_ms,
    .read_adc = read_adc,
    .lid_is_open = lid_is_open,
    .set_lid_led = set_lid_led,
    .read_command = read_command,
    .serial_write = serial_write,
    .start_gpio_i2c = start_gpio_i2c,
    .prefer_gpio_i2c = !LAB2_USE_HAL_I2C,
};

const LabIo *board_start(void)
{
    if (HAL_Init() != HAL_OK) {
        halt();
    }
    SystemClock_Config();
    init_gpio();
    if (MX_USART2_UART_Init() != HAL_OK) {
        halt();
    }
    if (LAB2_USE_HAL_I2C) {
        stm_board.i2c_ready = MX_I2C1_Init() == HAL_OK;
    }
    stm_board.adc_ready = MX_ADC1_Init() == HAL_OK;
    stm_board.spi_ready = init_spi1() == HAL_OK;
    HAL_Delay(100);
    return &lab_io;
}

void board_idle(void)
{
    HAL_Delay(1);
}

void SysTick_Handler(void)
{
    HAL_IncTick();
}

static void halt(void)
{
    __disable_irq();
    for (;;) {
        __NOP();
    }
}
