"""Exercise the production selector, independent guard and fatal formatter.

Host logic only. ARM priority register reads are checked in the target build,
not emulated here. No claim about the timing-sensitive Wokwi failure is made.
"""
from pathlib import Path
import os
import subprocess

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/host'
OUT.mkdir(parents=True, exist_ok=True)


def function_body(source, signature):
    begin = source.index(signature)
    at = source.index('{', begin) + 1
    depth = 1
    while depth:
        depth += (source[at] == '{') - (source[at] == '}')
        at += 1
    return source[begin:at]


formatter = function_body((ROOT / 'firmware/RTOS/rtos_app.c').read_text(),
                          'void rtos_ready_failure(uint32_t state)')
generic = function_body((ROOT / 'firmware/RTOS/rtos_app.c').read_text(),
                        'void rtos_assert(void)')
prefix = r'''
#define LR4_HOST 1
#include "FreeRTOSConfig.h"
#include "text.h"
#include <assert.h>
#include <setjmp.h>
#include <stdio.h>
#include <string.h>
typedef uint32_t UBaseType_t;
typedef struct { UBaseType_t uxPriority; } Task;
typedef struct { unsigned count; } List_t;
static Task task;
static Task *pxCurrentTCB = &task;
static List_t pxReadyTasksLists[configMAX_PRIORITIES];
static UBaseType_t uxTopReadyPriority;
#define pdFALSE 0
#define listLIST_IS_EMPTY(list) (!(list)->count)
volatile uint32_t lr4_ready_observed;
static unsigned trace_calls, irq_stops;
static Text boot;
static jmp_buf stop;
static char reason[192];
static Text *recorder_boot_text(void) { return &boot; }
static uint32_t rtos_lock(void) { ++irq_stops;return 0; }
__attribute__((noreturn)) static void fatal(const char *message, const char *name) {
    assert(name == NULL);
    assert(strlen(message) < sizeof(reason));
    strcpy(reason, message);
    longjmp(stop, 1);
}
void rtos_trace_in(void *selected) { assert(selected == &task); ++trace_calls; }
#define __builtin_return_address(level) ((void *)(uintptr_t)UINT32_C(0x08004a01))
'''
checks = r'''
int main(void) {
    /* All 31 nonempty actual Ready sets against every cached bitmap. This
     * includes stale high bits, omitted higher tasks, and a zero cache. */
    for (uint32_t actual = 1; actual < 32; ++actual) {
      for (unsigned p = 0; p < configMAX_PRIORITIES; ++p)
        pxReadyTasksLists[p].count = (actual >> p) & 1;
      for (uint32_t bits = 0; bits < 32; ++bits) {
        UBaseType_t priority = 99;
        portGET_HIGHEST_PRIORITY(priority, bits);
        assert(priority == 31U - (unsigned)__builtin_clz(actual));
        assert(lr4_ready_observed == bits);
      }
    }
    /* With all queues empty, even a nonzero cache must not select a task. */
    memset(pxReadyTasksLists, 0, sizeof(pxReadyTasksLists));
    for (volatile unsigned bits = 0; bits < 32; ++bits) {
      if (setjmp(stop) == 0) {
        UBaseType_t priority = 99;
        portGET_HIGHEST_PRIORITY(priority, bits);
        assert(!"Empty Ready set continued");
      }
      assert(lr4_ready_observed == bits);
    }
    assert(strcmp(reason, "guard prior=31 now=65280") == 0);
    assert(irq_stops == 32);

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
    assert(strcmp(reason, "guard prior=3233808642 now=258") == 0);
    assert(trace_calls == 0 && irq_stops == 33);
    assert(boot.used < sizeof(boot.bytes));

    /* A valid selection reaches the original trace without emitting FATAL. */
    task.uxPriority = 4;
    traceTASK_SWITCHED_IN();
    assert(trace_calls == 1 && irq_stops == 33);
    lr4_ready_observed = 31;
    if (setjmp(stop) == 0) {
        rtos_assert();
        assert(!"Generic assertion returned");
    }
    assert(strcmp(reason, "guard prior=31 now=134236673") == 0);
    assert(irq_stops == 34);
    puts("HOST_READY_DIAGNOSTIC PASS: selector, independent guard, original input and fatal text");
    return 0;
}
'''
source = OUT / 'ready-diagnostic.c'
source.write_text(prefix + formatter + generic + checks)
binary = OUT / 'ready-diagnostic'
subprocess.run([os.environ.get('HOST_CC', 'gcc'), '-std=c11', '-Wall', '-Wextra',
                '-Werror', '-O1', '-Ifirmware/RTOS', '-Ifirmware/App', str(source),
                'firmware/App/text.c', '-o', str(binary)], cwd=ROOT, check=True)
subprocess.run([str(binary)], cwd=ROOT, check=True)

# Run the actual emergency writer sequence too. END_FATAL must follow all
# numeric data and the optional task name, so a CLI match cannot truncate it.
app_source = (ROOT / 'firmware/RTOS/rtos_app.c').read_text()
start = app_source.rindex('__attribute__((noreturn)) static void fatal(')
fatal_body = function_body(app_source[start:],
                           '__attribute__((noreturn)) static void fatal(')
emergency_prefix = r'''
#define LR4_HOST 1
#include <assert.h>
#include <setjmp.h>
#include <stddef.h>
#include <string.h>
#include <stdio.h>
static jmp_buf stop;
static char bytes[512];
static unsigned disabled;
static unsigned rtos_lock(void) { ++disabled;return 0; }
static void __NOP(void) { longjmp(stop, 1); }
static void board_emergency_write(const char *text) { strcat(bytes, text); }
'''
emergency_checks = r'''
int main(void) {
    if (setjmp(stop) == 0) fatal("guard prior=31 now=134236673", NULL);
    assert(strcmp(bytes, "\r\nFATAL guard prior=31 now=134236673\r\nEND_FATAL\r\n") == 0);
    assert(disabled == 1);
    bytes[0] = 0;
    if (setjmp(stop) == 0) fatal("stack_overflow", "sensor");
    assert(strcmp(bytes, "\r\nFATAL stack_overflow task=sensor\r\nEND_FATAL\r\n") == 0);
    assert(disabled == 2);
    puts("HOST_FATAL_TERMINATOR PASS: complete row and task name precede END_FATAL");
    return 0;
}
'''
source = OUT / 'fatal-terminator.c'
source.write_text(emergency_prefix + fatal_body + emergency_checks)
binary = OUT / 'fatal-terminator'
subprocess.run([os.environ.get('HOST_CC', 'gcc'), '-std=c11', '-Wall', '-Wextra',
                '-Werror', '-O1', str(source), '-o', str(binary)], cwd=ROOT, check=True)
subprocess.run([str(binary)], cwd=ROOT, check=True)
