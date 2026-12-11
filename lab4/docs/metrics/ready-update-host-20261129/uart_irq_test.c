#include <assert.h>
#include <stdint.h>
typedef struct { uint32_t CR1,ISR,TDR,ICR; } FakeUart;
static FakeUart uart;
#define USART2 (&uart)
#define USART_CR1_TXEIE_TXFNFIE 1U
#define USART_CR1_TCIE 2U
#define USART_ISR_TXE_TXFNF 4U
#define USART_ISR_TC 8U
#define USART_ICR_TCCF 16U
#define CLEAR_BIT(a,b) ((a)&=~(b))
#define SET_BIT(a,b) ((a)|=(b))
static const char *uart_tx_data;
static uint16_t uart_tx_left;
static unsigned completions;
static void rtos_uart_complete_from_isr(void) { ++completions; }
void board_uart_tx_irq(void) {
    if((USART2->CR1&USART_CR1_TXEIE_TXFNFIE) && (USART2->ISR&USART_ISR_TXE_TXFNF)) {
        if(uart_tx_left) { USART2->TDR=(uint8_t)*uart_tx_data++;--uart_tx_left; }
        if(!uart_tx_left) {
            CLEAR_BIT(USART2->CR1,USART_CR1_TXEIE_TXFNFIE);
            SET_BIT(USART2->CR1,USART_CR1_TCIE);
        }
    } else if((USART2->CR1&USART_CR1_TCIE) && (USART2->ISR&USART_ISR_TC)) {
        CLEAR_BIT(USART2->CR1,USART_CR1_TCIE);
        USART2->ICR=USART_ICR_TCCF;
        rtos_uart_complete_from_isr();
    }
}
int main(void) {
    uart_tx_data="AB";uart_tx_left=2;uart.CR1=1U|32U;uart.ISR=4U|8U;
    board_uart_tx_irq();assert(uart.TDR=='A' && uart_tx_left==1 && completions==0);
    uart.ISR=4U|8U;board_uart_tx_irq();
    assert(uart.TDR=='B' && !uart_tx_left && completions==0);
    assert((uart.CR1&3U)==2U && (uart.CR1&32U));
    uart.ISR=4U;board_uart_tx_irq();assert(completions==0);
    uart.ISR=4U|8U;board_uart_tx_irq();assert(completions==1 && !(uart.CR1&3U));
    board_uart_tx_irq();assert(completions==1);
    return 0;
}
