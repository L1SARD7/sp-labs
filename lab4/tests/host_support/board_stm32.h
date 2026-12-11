#ifndef HOST_BOARD_STM32_H
#define HOST_BOARD_STM32_H
#include "FreeRTOS.h"
#include <unistd.h>
typedef struct { volatile uint32_t BSRR,ODR; } GPIO_TypeDef;
typedef struct { uint32_t Pin,Mode,Speed; } GPIO_InitTypeDef;
typedef struct { volatile uint32_t LOAD,VAL,CTRL; } HostSysTick;
extern GPIO_TypeDef host_a,host_b;
extern HostSysTick host_systick;
#define GPIOA (&host_a)
#define GPIOB (&host_b)
#define SysTick (&host_systick)
#define SystemCoreClock 48000000U
#define GPIO_PIN_1 (1U<<1)
#define GPIO_PIN_6 (1U<<6)
#define GPIO_PIN_11 (1U<<11)
#define GPIO_PIN_12 (1U<<12)
#define GPIO_PIN_15 (1U<<15)
#define GPIO_MODE_OUTPUT_PP 0
#define GPIO_SPEED_FREQ_LOW 0
#define SysTick_IRQn 0
#define SysTick_CTRL_CLKSOURCE_Msk 4
#define SysTick_CTRL_TICKINT_Msk 2
#define SysTick_CTRL_ENABLE_Msk 1
#define __get_PRIMASK() ((uint32_t)xPortSetInterruptMask())
#define __disable_irq() vPortDisableInterrupts()
#define __set_PRIMASK(x) vPortClearInterruptMask(x)
#define __NOP() ((void)0)
#define __WFI() usleep(100)
#define HAL_GPIO_Init(a,b) ((void)(a),(void)(b))
#define HAL_NVIC_SetPriority(a,b,c) ((void)(a),(void)(b),(void)(c))
#endif
