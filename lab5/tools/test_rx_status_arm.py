"""Linked status shortcut: ring wrap, grammar fallback and bounded consumption.

The same inputs also run on the prior ELF with --elf. Peripheral arrivals,
time and kernel post sinks are modeled; instruction counts are not MCU time.
"""
from arm_uart_model import *
import hashlib

gate = symbols['bsp_rx_gate']
cases = []

def target(start=0):
    t = Target()
    t.real_locks = t.real_irq = t.real_clock = True
    t.source = 1
    for name in ('whole_us', 'clock_last', 'switched_at'):
        t.u.mem_write(symbols[name], struct.pack('<Q', t.now))
    t.u.mem_write(gate, bytes([start, start, 0]))
    return t

def raw(t, data):
    t.fifo1.extend(data)
    t.flags1 = RXNE
    while t.fifo1:
        t.call('USART1_IRQHandler')

def queued(t):
    head, tail = t.u.mem_read(gate, 2)
    return (head - tail) & 15

def consume(t):
    t.call('USART2_IRQHandler')

def drain(t):
    for _ in range(16):
        if not queued(t): return
        consume(t)
    raise AssertionError('consumer did not finish')

def inbox_count(t):
    return int.from_bytes(t.u.mem_read(symbols['inbox'] + (16 if args.elf else 20), 2), 'little')

for start in range(16):
    t = target(start)
    raw(t, b'status\n')
    consume(t)
    assert inbox_count(t) == 1 and queued(t) == 0
    assert not t.allocation_count and t.commands == [('status', bytes([1, 0]))]
    cases.append('complete_line_at_ring_slot_' + str(start))

for start in range(16):
    t = target(start)
    raw(t, b'status\nstatus\n')
    consume(t)
    assert queued(t) >= 6, 'consumer exceeded eight-byte bound'
    drain(t)
    assert inbox_count(t) == 2 and not t.allocation_count
    cases.append('two_lines_with_eight_byte_budget_at_slot_' + str(start))

for label, payload, count, line in (
    ('invalid_utf8_prefix', b'\xc0status\n', 0, ('status', bytes([1, 1]))),
    ('nonmatching_prefix', b'Xstatus\n', 0, ('Xstatus', bytes([1, 0]))),
    ('near_match', b'statuX\n', 0, ('statuX', bytes([1, 0]))),
    ('carriage_return', b'status\r', 1, None),
    ('carriage_return_linefeed', b'status\r\n', 1, None),
    ('escape_prefix', b'\x1b[Astatus\n', 1, None),
    ('backspace_edit', b'statux\b' + b's\n', 1, None),
):
    t = target()
    raw(t, payload)
    drain(t)
    assert inbox_count(t) == count, (label, inbox_count(t))
    if line: assert t.commands == [line], (label, t.commands)
    else: assert not t.allocation_count, label
    cases.append(label)

t = target()
raw(t, b'sta')
consume(t)
t.now += 1000
raw(t, b'tus\n')
consume(t)
assert inbox_count(t) == 1
assert struct.unpack('<Q', t.u.mem_read(symbols['inbox'], 8))[0] == 1000000
cases.append('split_prefix_keeps_first_captured_byte_timestamp')

t = target()
t.u.mem_write(gate + 76, b'status\n')  # A previous, already freed ring slot.
raw(t, b'sta')
consume(t)
assert inbox_count(t) == 0 and not t.commands
raw(t, b'tus\n')
consume(t)
assert inbox_count(t) == 1
cases.append('partial_prefix_cannot_match_unowned_stale_suffix')

t = target()
t.now = 100
t.tick_override = 10
for name in ('whole_us', 'clock_last', 'switched_at'):
    t.u.mem_write(symbols[name], struct.pack('<Q', 0))
raw(t, b'status\n')
t.u.mem_write(gate + 12, struct.pack('<I', 0))
consume(t)
assert inbox_count(t) == 1
assert struct.unpack('<Q', t.u.mem_read(symbols['inbox'], 8))[0] == 0
cases.append('inconsistent_clock_origin_saturates_at_zero_without_unsigned_underflow')

# Leave a prior CRLF boundary, then deliver another complete line at wrap.
t = target(12)
raw(t, b'status\r')
drain(t)
raw(t, b'\nstatus\n')
drain(t)
assert inbox_count(t) == 2
cases.append('prior_crlf_does_not_duplicate_or_skip_next_line')

t = target()
t.frame(b'ABC')
raw(t, b'status\n')
steps = [0]
def instruction(*ignored): steps[0] += 1
hook = t.u.hook_add(UC_HOOK_CODE, instruction)
consume(t)
t.u.hook_del(hook)
assert inbox_count(t) == 1 and t.output == b'A'
assert t.yield_depths and all(d > 0 for d in t.yield_depths)
assert int.from_bytes(t.u.mem_read(symbols['lr4_irq_depth'], 4), 'little') == 0
cases.append('status_with_active_tx_keeps_tracked_isr_yield_and_one_output_byte')

path = args.elf or root / 'build/firmware.elf'
result = {'result': 'PASS', 'domain': 'ACTUAL_ARM_RX_PARSER_WITH_MODELED_UART_CLOCK_QP_SINKS_NOT_WOKWI',
          'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
          'cases': cases, 'complete_status_consumer_instructions': steps[0],
          'consumer_byte_bound': 8, 'heap_or_line_event_for_exact_status': False,
          'wire_timing': 'NOT_MEASURED'}
if args.elf:
    destination = root / 'build/rx-status-legacy-validation.json'
else:
    prior = json.loads((root / 'build/rx-status-legacy-validation.json').read_text())
    result['baseline_consumer_instructions'] = prior['complete_status_consumer_instructions']
    destination = root / 'build/rx-status-arm-validation.json'
destination.write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({k: result[k] for k in ('result', 'domain', 'complete_status_consumer_instructions')}, indent=2))
