
#define LR4_HOST 1
#include "FreeRTOSConfig.h"
#include "text.h"
#include <assert.h>
#include <setjmp.h>
#include <stdio.h>
#include <string.h>
typedef uint32_t UBaseType_t;
typedef struct { UBaseType_t uxPriority; } Task;
typedef struct { unsigned count; } List;
static Task task;
static Task *pxCurrentTCB = &task;
static List pxReadyTasksLists[configMAX_PRIORITIES];
static UBaseType_t uxTopReadyPriority;
#define pdFALSE 0
#define listLIST_IS_EMPTY(list) (!(list)->count)
volatile uint32_t lr4_ready_observed;
static unsigned trace_calls, irq_stops;
static Text boot;
static jmp_buf stop;
static char reason[192];
static Text *recorder_boot_text(void) { return &boot; }
static void __disable_irq(void) { ++irq_stops; }
__attribute__((noreturn)) static void fatal(const char *message, const char *name) {
    assert(name == NULL);
    assert(strlen(message) < sizeof(reason));
    strcpy(reason, message);
    longjmp(stop, 1);
}
void rtos_trace_in(void *selected) { assert(selected == &task); ++trace_calls; }
void rtos_assert(void) { assert(!"Unexpected generic assertion"); longjmp(stop, 2); }
void rtos_ready_failure(uint32_t state) {
    __disable_irq();
    /* Execution stops here. Borrow the boot buffer instead of adding a large
     * fault-handler stack frame or accessing a task's possibly stale TLS. */
    Text *t=recorder_boot_text();
    text_start(t,"ready");
    text_key(t," prior=",lr4_ready_observed);
    text_key(t," now=",state);
    fatal(t->bytes,NULL);
}
int main(void) {
    /* Every valid bitmap uses the highest set bit, independently determined
     * by the host compiler's CLZ, and records the unshifted selection input. */
    for (uint32_t bits = 1; bits < 32; ++bits) {
        UBaseType_t priority = 99;
        portGET_HIGHEST_PRIORITY(priority, bits);
        assert(priority == 31U - (unsigned)__builtin_clz(bits));
        assert(lr4_ready_observed == bits);
    }
    /* Empty input must stop; selecting an arbitrary priority is forbidden. */
    if (setjmp(stop) == 0) {
        UBaseType_t priority;
        portGET_HIGHEST_PRIORITY(priority, 0);
        assert(!"Empty bitmap continued");
    }
    assert(strcmp(reason, "ready prior=0 now=65280") == 0);
    assert(irq_stops == 1);

    /* The guard follows the actual lists even if the cache omits their bits.
     * Preserve the observation made before that cache changes. */
    lr4_ready_observed = UINT32_C(0xc0c00102);
    uxTopReadyPriority = 2;
    task.uxPriority = 1;
    pxReadyTasksLists[4].count = 1;
    if (setjmp(stop) == 0) {
        traceTASK_SWITCHED_IN();
        assert(!"Higher Ready task was ignored");
    }
    assert(strcmp(reason, "ready prior=3233808642 now=258") == 0);
    assert(trace_calls == 0 && irq_stops == 2);
    assert(boot.used < sizeof(boot.bytes));

    /* A valid selection reaches the original trace without emitting FATAL. */
    task.uxPriority = 4;
    traceTASK_SWITCHED_IN();
    assert(trace_calls == 1 && irq_stops == 2);
    puts("HOST_READY_DIAGNOSTIC PASS: selector, independent guard, original input and fatal text");
    return 0;
}
