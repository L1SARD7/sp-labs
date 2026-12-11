"""Actual ARM raw RX/deferred parser and NVIC gate, with modeled peripherals.
QP posting/allocation, UART flags and clock progression are controlled sinks.
The BSP lock, both IRQ bodies and their accounting execute from the product ELF.
This proves gate/buffer behavior, not Wokwi throughput or MCU execution time.
"""
from arm_uart_model import *
import hashlib

RAW, CONSUMER = 1 << 27, 1 << 28
ALL = RAW | CONSUMER | (1 << 7)
gate = symbols['bsp_rx_gate']
cases = []

def target():
    t = Target()
    t.source = 1
    t.real_locks = t.real_irq = True
    return t

def get(t, name):
    return int.from_bytes(t.u.mem_read(symbols[name], 4), 'little')

def put(t, name, n):
    t.u.mem_write(symbols[name], struct.pack('<I', n))

def queued(t):
    head, tail = t.u.mem_read(gate, 2)
    return (head - tail) & 15

def inbox(t):
    return struct.unpack('<QQIHB', t.u.mem_read(symbols['inbox'], 23))

def raw(t, data):
    t.flags1 |= RXNE
    t.fifo1.extend(data)
    calls = t.lock_calls, t.irq_calls, t.allocation_count, len(t.commands)
    t.call('USART1_IRQHandler')
    assert calls == (t.lock_calls, t.irq_calls, t.allocation_count, len(t.commands))

def drain(t):
    calls = 0
    for _ in range(16):
        if not t.pending & CONSUMER:
            return calls
        assert t.enabled & CONSUMER
        t.call('USART2_IRQHandler')
        calls += 1
    raise AssertionError('Deferred RX did not drain')

t = target()
token = t.call('rtos_lock')
assert t.enabled == RAW and get(t, 'lr4_mask_active') == 1
raw(t, b'status\n')
assert get(t, 'received') == 7 and get(t, 'dropped') == 0
assert queued(t) == 7 and t.pending == 0 and not t.commands
t.now += 5000
t.call('rtos_unlock', token)
assert t.pending & CONSUMER and not t.commands
drain(t)
assert queued(t) == 0 and inbox(t) == (1000000, 0, 0, 1, 1)
assert len(t.commands) == 1 and t.allocation_count == 0
assert get(t, 'lr4_irq_depth') == 0 and t.enabled == ALL
assert t.yield_depths and all(d > 0 for d in t.yield_depths)
cases.append('raw_capture_under_real_lock_has_no_kernel_calls_and_preserves_queue_wait')

t = target()
put(t, 'lr4_port_nesting', 1)
raw(t, b'status\n')
assert queued(t) == 7 and not t.pending and not t.commands
put(t, 'lr4_port_nesting', 0)
t.call('rtos_deferred_poll')
drain(t)
assert inbox(t)[3:] == (1, 1) and queued(t) == 0
cases.append('kernel_nesting_defers_parser_until_poll_after_release')

for label, start, wait in (
    ('microsecond_wrap', (1 << 32) - 300, 1000),
    ('hal_millisecond_wrap', ((1 << 32) - 1) * 1000 + 900, 1200),
):
    t = target()
    t.now = start
    token = t.call('rtos_lock')
    raw(t, b'status\n')
    t.now += wait
    t.call('rtos_unlock', token)
    drain(t)
    assert inbox(t)[0] == start, (label, inbox(t), start)
    cases.append('raw_timestamp_survives_' + label)

t = target()
t.now = 1000900
t.tick_override = 1000
token = t.call('rtos_lock')
raw(t, b'status\n')
t.now += 200
t.call('rtos_unlock', token)
drain(t)
assert inbox(t)[0] == 1000900
cases.append('pending_hal_tick_wrap_preserves_pre_wrap_origin')

t = target()
t.now = 1001100
t.tick_override = 1000
token = t.call('rtos_lock')
raw(t, b'status\n')
t.now += 200
t.tick_override = None
t.call('rtos_unlock', token)
drain(t)
assert 0 <= 1001100 - inbox(t)[0] <= 1000
cases.append('stale_hal_tick_timestamp_is_conservative_by_at_most_one_tick')

t = target()
consumers = 0
for request in range(40):
    token = t.call('rtos_lock')
    for byte in b'sta':
        raw(t, [byte])
        t.now += 87
    assert not t.pending
    t.call('rtos_unlock', token)
    consumers += drain(t)
    for byte in b'tus\n':
        raw(t, [byte])
        t.now += 87
        consumers += drain(t)
assert inbox(t) == (1000000, 609 * 780, 609 * 39, 40, 40), inbox(t)
assert len(t.commands) == 1 and not t.allocation_count
assert get(t, 'received') == 280 and get(t, 'dropped') == 0
assert consumers == 40, consumers
cases.append('forty_frames_with_masked_prefixes_count_bytes_once_without_line_pool')

t = target()
raw(t, b'sta')
t.call('rtos_deferred_poll')
assert not t.pending and queued(t) == 3 and not t.commands
raw(t, b'tus\n')
assert drain(t) == 1 and inbox(t)[3:] == (1, 1)
cases.append('partial_prefix_does_not_wake_parser_before_line_or_eight_bytes')

t = target()
t.u.mem_write(gate + 2, b'\1')
t.call('rtos_deferred_poll')
assert drain(t) == 1 and not t.pending and not t.u.mem_read(gate + 2, 1)[0]
assert not t.commands and not queued(t)
cases.append('stale_ready_hint_causes_only_one_empty_irq_then_clears')

t = target()
put(t, 'lr4_irq_depth', 1)
t.phase_read_advance_us = 10
raw(t, b'x\n')
assert get(t, 'lr4_irq_depth') == 1
assert t.u.mem_read(gate + 4, 8) == b'\0' * 8
cases.append('nested_raw_rx_leaves_cost_to_tracked_outer_irq')

t = target()
token = t.call('rtos_lock')
for byte in b'X' * 20:
    raw(t, [byte])
assert queued(t) == 15 and get(t, 'received') == 20 and get(t, 'dropped') == 5
t.call('rtos_unlock', token)
t.call('USART2_IRQHandler')
assert queued(t) == 7 and t.pending & CONSUMER
drain(t)
assert queued(t) == 0 and t.u.mem_read(symbols['rx'] + 64 + 56, 1)[0] == 15
assert get(t, 'lr4_irq_depth') == 0
cases.append('bounded_ring_reports_overflow_and_consumer_re_pends_after_eight_bytes')

t = target()
t.fifo1 = list(b'X' * 20)
t.flags1 = RXNE
counts = []
for expected in (8, 16, 20):
    calls = t.lock_calls, t.irq_calls, t.allocation_count, len(t.commands)
    t.call('USART1_IRQHandler')
    assert calls == (t.lock_calls, t.irq_calls, t.allocation_count, len(t.commands))
    assert t.rdr1_reads == expected
    counts.append(t.rdr1_reads)
    drain(t)
assert not t.fifo1 and get(t, 'dropped') == 0
cases.append('raw_drain_budget_eight_never_prefetches_past_budget')

t = target()
t.flags1 = 8 | 2
t.call('USART1_IRQHandler')
assert t.rdr1_reads == 0 and get(t, 'ores') == 1
assert not queued(t) and not t.commands
cases.append('error_only_irq_clears_flags_without_empty_rdr_read')

t = target()
t.u.mem_write(symbols['running'], b'\0')
raw(t, b'x')
assert get(t, 'received') == 1 and get(t, 'dropped') == 1
assert not queued(t) and not t.commands
cases.append('pre_running_input_is_counted_as_drop_without_kernel_call')

t = target()
initial_idle = t.call('idle_observed')
start = t.now
t.phase_read_advance_us = 10
raw(t, b'x')
t.phase_read_advance_us = 0
extra, idle = struct.unpack('<II', t.u.mem_read(gate + 4, 8))
observed_idle = t.call('idle_observed')
busy = (t.now - start) - (observed_idle - initial_idle)
assert extra > 0 and idle == extra and busy >= extra
cases.append('raw_irq_body_is_in_irq_total_and_debited_from_idle_load')

path = args.elf or root / 'build/firmware.elf'
receipt = {
    'result': 'PASS', 'domain': 'ACTUAL_ARM_RX_GATE_WITH_MODELED_CLOCK_UART_AND_QP_SINKS',
    'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'cases': cases,
    'raw_ring_slots': 16, 'raw_ring_payload_capacity': 15,
    'consumer_irqs_for_280_byte_40_line_batch': consumers,
    'drain_cumulative_counts': counts, 'wokwi_wire_throughput': 'NOT_MEASURED',
}
(root / 'build/rx-irq-arm-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(json.dumps(receipt, indent=2))
