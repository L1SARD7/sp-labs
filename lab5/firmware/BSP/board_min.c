#include "board.h"
#include "board_stm32.h"
#include "bsp.h"
#include <string.h>
static char const *volatile tx_data;
static volatile uint8_t tx_left;
#ifdef LR5_DIAGNOSTICS
enum { ECHO_SIZE = 16 };
#else
enum { ECHO_SIZE = 64 };
#endif
static uint8_t echo_data[ECHO_SIZE];
static volatile uint8_t echo_head, echo_tail, echo_lost;
static volatile bool tx_prefix;
_Static_assert(sizeof(((Text *)0)->bytes) <= UINT8_MAX, "UART frame length");
void board_emergency_write(char const *s);
const LabIo *board_start(void) {
    HAL_Init();
    RCC_OscInitTypeDef o = {.OscillatorType = RCC_OSCILLATORTYPE_HSI,
                            .HSIState = RCC_HSI_ON,
                            .HSIDiv = RCC_HSI_DIV1,
                            .HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT};
    RCC_ClkInitTypeDef c = {.ClockType =
                                RCC_CLOCKTYPE_SYSCLK | RCC_CLOCKTYPE_HCLK | RCC_CLOCKTYPE_PCLK1,
                            .SYSCLKSource = RCC_SYSCLKSOURCE_HSI,
                            .SYSCLKDivider = RCC_SYSCLK_DIV1,
                            .AHBCLKDivider = RCC_HCLK_DIV1,
                            .APB1CLKDivider = RCC_APB1_DIV1};
    if (HAL_RCC_OscConfig(&o) != HAL_OK || HAL_RCC_ClockConfig(&c, FLASH_LATENCY_1) != HAL_OK)
        for (;;)
            __NOP();
    __HAL_RCC_GPIOA_CLK_ENABLE();
    __HAL_RCC_GPIOB_CLK_ENABLE();
    __HAL_RCC_USART2_CLK_ENABLE();
    __HAL_RCC_SPI1_CLK_ENABLE();
    __HAL_RCC_ADC_CLK_ENABLE();
    GPIO_InitTypeDef p = {.Pin = VCP_PINS, .Mode = GPIO_MODE_AF_PP, .Alternate = VCP_AF};
    HAL_GPIO_Init(GPIOA, &p);
    USART2->CR1 = 0;
    USART2->CR2 = 0;
    USART2->CR3 = 0;
    USART2->PRESC = 0;
    USART2->BRR = 417;
    USART2->CR1 = USART_CR1_UE | USART_CR1_TE | USART_CR1_RE;
    p.Pin = FLASH_SPI_PINS;
    p.Speed = GPIO_SPEED_FREQ_HIGH;
    p.Alternate = FLASH_SPI_AF;
    HAL_GPIO_Init(GPIOB, &p);
    p.Pin = FLASH_CS;
    p.Mode = GPIO_MODE_OUTPUT_PP;
    p.Speed = GPIO_SPEED_FREQ_LOW;
    HAL_GPIO_Init(GPIOB, &p);
    GPIOB->BSRR = FLASH_CS;
    SPI1->CR1 = SPI_CR1_MSTR | SPI_CR1_SSM | SPI_CR1_SSI | SPI_BAUDRATEPRESCALER_128;
    SPI1->CR2 = SPI_DATASIZE_8BIT | SPI_RXFIFO_THRESHOLD;
    p.Pin = LID_LED;
    HAL_GPIO_Init(GPIOA, &p);
    p.Pin = LID_INPUT;
    p.Mode = GPIO_MODE_INPUT;
    p.Pull = GPIO_PULLUP;
    HAL_GPIO_Init(GPIOA, &p);
    p.Pin = ADC_NTC;
    p.Mode = GPIO_MODE_ANALOG;
    p.Pull = GPIO_NOPULL;
    HAL_GPIO_Init(GPIOA, &p);
    ADC1->CR = ADC_CR_ADVREGEN;
    ADC1->CFGR1 = 0;
    ADC1->CFGR2 = ADC_CLOCK_SYNC_PCLK_DIV4;
    ADC1->SMPR = ADC_SAMPLETIME_39CYCLES_5 | (ADC_SAMPLETIME_39CYCLES_5 << ADC_SMPR_SMP2_Pos);
    ADC1->CHSELR = ADC_CHSELR_CHSEL0;
    HAL_Delay(1);
    ADC1->CR |= ADC_CR_ADEN;
    HAL_Delay(100);
    return NULL;
}
void board_adc_start_async(void) {
    ADC1->ISR = ADC_ISR_EOC | ADC_ISR_EOS | ADC_ISR_OVR;
    ADC1->CR |= ADC_CR_ADSTART;
}
bool board_adc_read_async(uint16_t *raw) {
    if (!(ADC1->ISR & ADC_ISR_EOC))
        return false;
    *raw = ADC1->DR;
    return true;
}
void board_uart_send_frame(char const *s) {
    uint8_t length = strlen(s);
    uint32_t enabled = NVIC_GetEnableIRQ(USART2_IRQn);
    NVIC_DisableIRQ(USART2_IRQn);
    tx_data = s;
    tx_left = length;
    tx_prefix = echo_head != echo_tail;
    __DMB();
    if (tx_left) {
        CLEAR_BIT(USART2->CR1, USART_CR1_TCIE);
        USART2->ICR = USART_ICR_TCCF;
        SET_BIT(USART2->CR1, USART_CR1_TXEIE_TXFNFIE);
    }
    if (enabled)
        NVIC_EnableIRQ(USART2_IRQn);
}
/* Called only by the RX ISR. Echo follows the whole current output frame;
 * it never inserts typed characters into a REPORT/TASK/RECORD line. */
void board_uart_echo(uint8_t b) {
    char one[2] = {(char)b, 0};
    char const *s = b == 8 ? "\b \b" : b == '\r' ? "\r\n" : b == 21 ? "\r\033[K> " : one;
    unsigned length = strlen(s);
    if (length > (unsigned)((echo_tail - echo_head - 1U) & (ECHO_SIZE - 1U))) {
        if (echo_lost < UINT8_MAX)
            ++echo_lost;
        return;
    }
    while (*s) {
        echo_data[echo_head] = *s++;
        echo_head = (echo_head + 1U) & (ECHO_SIZE - 1U);
    }
    __DMB();
    CLEAR_BIT(USART2->CR1, USART_CR1_TCIE);
    SET_BIT(USART2->CR1, USART_CR1_TXEIE_TXFNFIE);
}
uint32_t board_uart_echo_lost(void) { return echo_lost; }
void board_uart_tx_irq(void) {
    if ((USART2->CR1 & USART_CR1_TXEIE_TXFNFIE) && (USART2->ISR & USART_ISR_TXE_TXFNF)) {
        if (tx_left && !tx_prefix) {
            USART2->TDR = (uint8_t)*tx_data++;
            --tx_left;
        } else if (echo_head != echo_tail) {
            USART2->TDR = echo_data[echo_tail];
            echo_tail = (echo_tail + 1U) & (ECHO_SIZE - 1U);
        }
        if (echo_head == echo_tail)
            tx_prefix = false;
        if (!tx_left && echo_head == echo_tail) {
            CLEAR_BIT(USART2->CR1, USART_CR1_TXEIE_TXFNFIE);
            SET_BIT(USART2->CR1, USART_CR1_TCIE);
        }
    } else if ((USART2->CR1 & USART_CR1_TCIE) && (USART2->ISR & USART_ISR_TC)) {
        CLEAR_BIT(USART2->CR1, USART_CR1_TCIE);
        USART2->ICR = USART_ICR_TCCF;
        extern void rtos_uart_complete_from_isr(void);
        if (tx_data) {
            tx_data = NULL;
            rtos_uart_complete_from_isr();
        }
    }
}
void board_emergency_write(char const *s) {
    CLEAR_BIT(USART2->CR1, USART_CR1_TXEIE_TXFNFIE | USART_CR1_TCIE);
    while (*s) {
        unsigned budget = 100000;
        while (!(USART2->ISR & USART_ISR_TXE_TXFNF) && --budget) {
        }
        if (!budget)
            return;
        USART2->TDR = (uint8_t)*s++;
    }
}
void SysTick_Handler(void) {
    rtos_irq_enter();
    rtos_tick();
    rtos_irq_exit();
}
