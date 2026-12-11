"""Run the linked PendSV entry on actual ARM instructions.

Exception-return values and processor mode are supplied as deterministic
inputs. The original context-switch body is a sink: it must only be entered
from Thread/PSP with no mask or kernel critical nesting.
"""
from pathlib import Path
import json
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE
from unicorn.arm_const import UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_SP, UC_ARM_REG_XPSR, UC_ARM_REG_PRIMASK

r = Path(__file__).resolve().parents[1]
with (r / 'build/firmware.elf').open('rb') as stream:
    elf = ELFFile(stream)
    segments = [(p['p_vaddr'], p.data()) for p in elf.iter_segments() if p['p_type'] == 'PT_LOAD' and p['p_filesz']]
    entries = list(elf.get_section_by_name('.symtab').iter_symbols())
    symbols = {s.name: s['st_value'] for s in entries}
    size = next(s['st_size'] for s in entries if s.name == '__wrap_PendSV_Handler')
assert struct.unpack('<I', (r / 'build/firmware.bin').read_bytes()[14 * 4:15 * 4])[0] == (symbols['__wrap_PendSV_Handler'] | 1)

def machine():
    u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
    for base, size in ((0x08000000, 0x10000), (0x20000000, 0x4000), (0xE000E000, 0x1000)):
        u.mem_map(base, size)
    for address, data in segments:
        u.mem_write(address, data)
    u.reg_write(UC_ARM_REG_SP, 0x20003000)
    return u

def put(u, name, value):
    u.mem_write(symbols[name], struct.pack('<I', value))

results = []
for label, lr, mask, nesting, irq_depth, allowed in (
    ('thread_psp', 0xFFFFFFFD, 0, 0, 0, True),
    ('uart_handler', 0xFFFFFFF1, 0, 0, 0, False),
    ('handler_masked', 0xFFFFFFF1, 1, 0, 0, False),
    ('thread_msp', 0xFFFFFFF9, 0, 0, 0, False),
    ('thread_masked', 0xFFFFFFFD, 1, 0, 0, False),
    ('thread_critical', 0xFFFFFFFD, 0, 1, 0, False),
    ('tracked_uart_active', 0xFFFFFFFD, 0, 0, 1, False),
    ('tracked_nested_active', 0xFFFFFFFD, 0, 0, 2, False),
    ('tracked_mask_active', 0xFFFFFFFD, 0, 0, 0, False),
    ('bootstrap', 0xFFFFFFF9, 0, 0xAAAAAAAA, 0, False),
):
    u = machine()
    put(u, 'lr4_port_nesting', nesting)
    put(u, 'lr4_irq_depth', irq_depth)
    put(u, 'lr4_mask_active', int(label == 'tracked_mask_active'))
    put(u, 'lr4_pendsv_deferred', 0)
    u.reg_write(UC_ARM_REG_LR, lr)
    u.reg_write(UC_ARM_REG_XPSR, 0x0100000E)
    u.reg_write(UC_ARM_REG_PRIMASK, mask)
    entered = []

    def sink(machine, address, size, data):
        entered.append(True)
        machine.emu_stop()

    target = symbols.get('__real_PendSV_Handler', symbols['PendSV_Handler']) & ~1
    u.hook_add(UC_HOOK_CODE, sink, begin=target, end=target)

    def before_return(machine, address, size, data):
        if bytes(machine.mem_read(address, 2)) == b'\x70\x47':
            machine.emu_stop()

    start = symbols['__wrap_PendSV_Handler'] & ~1
    u.hook_add(UC_HOOK_CODE, before_return, begin=start, end=start + size - 1)
    u.emu_start(start | 1, 0x0800FFF0, count=10000)
    deferred = struct.unpack('<I', u.mem_read(symbols['lr4_pendsv_deferred'], 4))[0]
    assert bool(entered) == allowed, (label, 'unsafe context switch', bool(entered))
    assert deferred == (0 if allowed else 1), (label, deferred)
    print(label, 'PASS')
    results.append(label)

if 'rtos_deferred_poll' in symbols:
    for label, ipsr, mask, nesting, irq_depth, requested in (
        ('idle_thread_resumes', 0, 0, 0, 0, True),
        ('uart_does_not_repend', 44, 0, 0, 0, False),
        ('tick_does_not_repend', 15, 0, 0, 0, False),
        ('masked_thread_waits', 0, 1, 0, 0, False),
        ('critical_thread_waits', 0, 0, 1, 0, False),
        ('tracked_irq_waits', 0, 0, 0, 1, False),
        ('tracked_mask_waits', 0, 0, 0, 0, False),
    ):
        u = machine()
        put(u, 'lr4_port_nesting', nesting)
        put(u, 'lr4_irq_depth', irq_depth)
        put(u, 'lr4_mask_active', int(label == 'tracked_mask_waits'))
        put(u, 'lr4_pendsv_deferred', 1)
        u.reg_write(UC_ARM_REG_XPSR, 0x01000000 | ipsr)
        u.reg_write(UC_ARM_REG_PRIMASK, mask)
        u.reg_write(UC_ARM_REG_LR, 0x0800FFF1)
        function = 'rtos_deferred_poll'
        u.emu_start(symbols[function] | 1, 0x0800FFF0, count=10000)
        pending = bool(struct.unpack('<I', u.mem_read(0xE000ED04, 4))[0] & (1 << 28))
        deferred = struct.unpack('<I', u.mem_read(symbols['lr4_pendsv_deferred'], 4))[0]
        assert pending == requested and deferred == (0 if requested else 1), (label, pending, deferred)
        print(label, 'PASS')
        results.append(label)
    # The IdleHook may be inlined by LTO. Exercise its real caller until the
    # linked helper is entered, instead of requiring an artificial symbol.
    u = machine()
    reached = []
    def idle_sink(machine, address, size, data):
        reached.append(True)
        machine.emu_stop()
    target = symbols['rtos_deferred_poll'] & ~1
    u.hook_add(UC_HOOK_CODE, idle_sink, begin=target, end=target)
    idle = next(n for n in symbols if n.startswith('prvIdleTask'))
    u.emu_start(symbols[idle] | 1, 0x0800FFF0, count=10000)
    assert reached, 'Actual FreeRTOS Idle task does not poll deferred switch'
    results.append('linked_idle_task_reaches_poll')
    print(results[-1], 'PASS')
receipt = {'result': 'PASS', 'build_id': json.loads((r / 'build/lr5-variants.json').read_text())['variants']['normal']['build_id'], 'domain': 'ARM_INSTRUCTIONS_WITH_MODELED_EXCEPTION_CONTEXT_NOT_WOKWI', 'cases': results}
(r / 'build/switch-guard-arm-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
