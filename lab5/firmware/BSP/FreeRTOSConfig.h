#ifndef FREERTOS_CONFIG_H
#define FREERTOS_CONFIG_H
#include <stddef.h>
#include <stdint.h>
#ifndef LR4_TICK_HZ
#define LR4_TICK_HZ 1000
#endif
#ifndef LR4_OVERFLOW_CHECK
#define LR4_OVERFLOW_CHECK 2
#endif
#ifndef LR4_HEAP_BYTES
#define LR4_HEAP_BYTES 0
#endif
uint64_t metrics_now_us(void *context);
__attribute__((noreturn, noinline)) void rtos_assert(void);
void rtos_trace_out(void *task);
void rtos_trace_in(void *task);
#define configCPU_CLOCK_HZ 48000000UL
#define configTICK_RATE_HZ LR4_TICK_HZ
#define configUSE_PREEMPTION 1
#define configUSE_TIME_SLICING 1
#define configMAX_PRIORITIES 5
#include "rtos_ready.h"
#define configMINIMAL_STACK_SIZE 80
#define configSTACK_DEPTH_TYPE uint32_t
#define configMAX_TASK_NAME_LEN 12
#define configTICK_TYPE_WIDTH_IN_BITS TICK_TYPE_WIDTH_32_BITS
#define configIDLE_SHOULD_YIELD 1
#define configSUPPORT_STATIC_ALLOCATION 1
#if LR4_HEAP_BYTES > 0
#define configSUPPORT_DYNAMIC_ALLOCATION 1
#else
#define configSUPPORT_DYNAMIC_ALLOCATION 0
#endif
#define configTOTAL_HEAP_SIZE LR4_HEAP_BYTES
#define configUSE_MALLOC_FAILED_HOOK 1
#define configCHECK_FOR_STACK_OVERFLOW LR4_OVERFLOW_CHECK
#define configUSE_IDLE_HOOK 1
#define configUSE_TICK_HOOK 1
#if defined(LR4_DIAGNOSTICS) || defined(LR5_DIAGNOSTICS)
#define configUSE_MUTEXES 1
#else
#define configUSE_MUTEXES 0
#endif
#define configUSE_RECURSIVE_MUTEXES 0
#define configUSE_COUNTING_SEMAPHORES 0
#define configUSE_TASK_NOTIFICATIONS 1
#define configTASK_NOTIFICATION_ARRAY_ENTRIES 2
#define configNUM_THREAD_LOCAL_STORAGE_POINTERS 1
#define configUSE_TIMERS 0
#define configUSE_TRACE_FACILITY 1
#define configUSE_STATS_FORMATTING_FUNCTIONS 0
#define configGENERATE_RUN_TIME_STATS 1
#define configRUN_TIME_COUNTER_TYPE uint64_t
#ifndef LR4_HOST
#define portCONFIGURE_TIMER_FOR_RUN_TIME_STATS() ((void)0)
#define portGET_RUN_TIME_COUNTER_VALUE() metrics_now_us(NULL)
#endif
#define configENABLE_MPU 0
#define configUSE_TICKLESS_IDLE 0
#define configCHECK_HANDLER_INSTALLATION 1
/* The generic handler uses no source arguments; keep the failure stop. */
#define configASSERT(x)                                                                            \
    do {                                                                                           \
        if (!(x))                                                                                  \
            rtos_assert();                                                                         \
    } while (0)
void rtos_trace_queue(void const *, uint32_t);
#define traceQUEUE_SEND(q) rtos_trace_queue((q), (q)->uxMessagesWaiting + 1U)
#define traceQUEUE_SEND_FROM_ISR(q) rtos_trace_queue((q), (q)->uxMessagesWaiting + 1U)
#define traceTASK_SWITCHED_OUT() rtos_trace_out((void *)pxCurrentTCB)
/* Check the actual Ready lists, independently of their cached bitmap. */
#define traceTASK_SWITCHED_IN()                                                                    \
    do {                                                                                           \
        for (UBaseType_t p = pxCurrentTCB->uxPriority + 1; p < configMAX_PRIORITIES; ++p) {        \
            if (lr4_ready_empty(p) == pdFALSE)                                                     \
                rtos_ready_failure((uint32_t)uxTopReadyPriority |                                  \
                                   ((uint32_t)pxCurrentTCB->uxPriority << 8));                     \
        }                                                                                          \
        rtos_trace_in((void *)pxCurrentTCB);                                                       \
    } while (0)
/* Own 1 kHz SysTick wrapper preserves the LR3 HAL/clock timebase. */
#define SysTick_Handler FreeRTOS_SysTick_Handler
#define INCLUDE_vTaskDelay 1
#define INCLUDE_xTaskDelayUntil 1
#define INCLUDE_vTaskSuspend 1
#if defined(LR4_DIAGNOSTICS) || defined(LR5_DIAGNOSTICS)
#define INCLUDE_xTaskAbortDelay 1
#else
#define INCLUDE_xTaskAbortDelay 0
#endif
#define INCLUDE_uxTaskPriorityGet 1
#define INCLUDE_vTaskPrioritySet 1
#define INCLUDE_xTaskGetSchedulerState 1
#define INCLUDE_xTaskGetIdleTaskHandle 1
#define INCLUDE_uxTaskGetStackHighWaterMark 1
#define INCLUDE_vTaskDelete 0
#endif
