"""Linked TXE/RX/TC paths with real BSP locks and controlled UART/clock inputs.

Instruction counts include the executed clock/lock code, not peripheral time.
Only allocator/post sinks and UART/SysTick arrival are modeled. Not Wokwi PASS.
"""
from arm_uart_model import *
import hashlib

path = args.elf or root / 'build/firmware.elf'
fast = 'fast_irq_charge' in symbols

def put(t, name, value, width=4):
    t.u.mem_write(symbols[name], int(value).to_bytes(width, 'little'))

def get(t, name, width=4):
    return int.from_bytes(t.u.mem_read(symbols[name], width), 'little')

def target():
    t = Target()
    t.real_locks = t.real_irq = t.real_clock = True
    put(t, 'whole_us', t.now, 8)
    put(t, 'clock_last', t.now, 8)
    return t

t = target()
t.frame(b'ABC')
steps = [0]
def instruction(u, address, size, data):
    steps[0] += 1
hook = t.u.hook_add(UC_HOOK_CODE, instruction)
locks = t.lock_calls
t.call('USART2_IRQHandler')
t.u.hook_del(hook)
assert bytes(t.output) == b'A' and t.write_depths == [1]
assert not t.commands and not t.allocation_count and t.completed == 0
assert get(t, 'lr4_irq_depth') == 0
measured = {'txe_arm_instructions': steps[0], 'txe_bsp_lock_calls': t.lock_calls-locks}
if not fast:
    receipt = {'result':'BASELINE_MEASURED','domain':'LINKED_ARM_WITH_MODELED_MMIO_NOT_WOKWI',
               'elf_sha256':hashlib.sha256(path.read_bytes()).hexdigest(), **measured}
    (root/'build/tx-irq-legacy-validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))
    raise SystemExit(0)
assert measured['txe_bsp_lock_calls'] == 0
cases = ['txe_sends_one_byte_with_tracked_depth_without_kernel_lock_or_post']

t = target()
t.frame(b'ABC')
t.phase_read_advance_us = 10
t.call('USART2_IRQHandler')
t.phase_read_advance_us = 0
extra,idle = struct.unpack('<II',t.u.mem_read(symbols['bsp_rx_gate']+4,8))
observed = t.call('idle_observed')
assert extra>0 and idle==extra and (t.now-1000000)-observed>=extra
assert get(t,'lr4_irq_depth')==0
cases.append('txe_body_time_is_charged_to_irq_and_debited_from_idle')

t = target()
t.frame(b'ABC')
put(t,'lr4_irq_depth',1)
t.phase_read_advance_us=10
t.call('USART2_IRQHandler')
assert get(t,'lr4_irq_depth')==1 and t.write_depths==[2]
assert t.u.mem_read(symbols['bsp_rx_gate']+4,8)==b'\0'*8
cases.append('nested_txe_leaves_cost_to_outer_irq_without_double_charge')

t = target()
t.frame(b'A')
t.pump()
assert bytes(t.output)==b'A' and t.completed==1
assert t.yield_depths and all(n>0 for n in t.yield_depths)
assert get(t,'lr4_irq_depth')==0
cases.append('tc_completion_stays_on_full_kernel_safe_path_once_per_frame')

t = target()
t.frame(b'ABC')
t.flags |= RXNE
t.u.mem_write(uart+36,struct.pack('<I',ord('x')))
before=t.irq_calls
t.call('USART2_IRQHandler')
assert t.irq_calls>before and bytes(t.output)==b'A'
assert t.u.mem_read(symbols['rx']+56,1)[0]==1
assert t.u.mem_read(symbols['rx'],1)==b'x'
cases.append('simultaneous_user_rx_uses_full_parser_while_tx_remains_intact')

t = target()
t.source=1
t.fifo1=list(b'status\n');t.flags1=RXNE
t.call('USART1_IRQHandler')
assert t.pending & (1<<28)
t.frame(b'ABC')
before=t.irq_calls
t.call('USART2_IRQHandler')
assert t.irq_calls>before and len(t.commands)==1 and bytes(t.output)==b'A'
assert get(t,'lr4_irq_depth')==0
cases.append('ready_raw_line_uses_full_parser_even_with_txe_enabled')

legacy = root/'build/tx-irq-legacy-validation.json'
prior = json.loads(legacy.read_text()) if legacy.exists() else None
if prior:assert measured['txe_arm_instructions']<prior['txe_arm_instructions']
receipt={'result':'PASS','domain':'ACTUAL_ARM_TX_RX_TC_WITH_MODELED_UART_CLOCK_QP_SINKS_NOT_WOKWI',
         'elf_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'cases':cases,
         **measured,'baseline':prior,'wire_timing':'NOT_MEASURED'}
(root/'build/tx-irq-arm-validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt,indent=2))
