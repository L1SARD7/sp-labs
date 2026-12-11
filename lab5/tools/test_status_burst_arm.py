"""Real ARM RX/inbox regression; UART, clock and QP posting are modeled."""
from arm_uart_model import *
import hashlib

def burst(t, count, source=1):
    for _ in range(count):
        for byte in b'status\n':
            t.receive(byte, source)
            t.now += 87

def dropped(t):
    return struct.unpack('<I', t.u.mem_read(symbols['dropped'], 4))[0]

def state(t):
    return struct.unpack('<QQIHB', t.u.mem_read(symbols['inbox'], 23))

t = Target()
t.allocation_limit = 2
burst(t, 40)
if 'inbox' not in symbols:
    assert len(t.commands) == 2 and dropped(t) == 38 * 7
    print('LEGACY_RX_BURST FAIL_EXPECTED accepted=2 rejected_bytes=266 requests=40')
    raise SystemExit(0)
first, total, last, count, pending = state(t)
assert (first, total, last, count, pending) == (1000000, 609 * 780, 609 * 39, 40, 40)
assert dropped(t) == 0 and t.allocation_count == 0 and len(t.commands) == 1
cases = ['forty_requests_preserved_without_line_pool_allocation']

t = Target()
burst(t, 134)
assert state(t)[3:] == (128, 128) and dropped(t) == 6 * 7
cases.append('capacity_128_reports_rejected_bytes')

t = Target()
t.reject_status = True
burst(t, 1)
assert state(t)[3:] == (0, 0) and dropped(t) == 7
cases.append('notification_rejection_restores_empty_batch')

t = Target()
burst(t, 1)
t.now += 1 << 32
burst(t, 1)
assert state(t)[3:] == (1, 1) and dropped(t) == 7
cases.append('unrepresentable_timestamp_gap_is_reported')

t = Target()
t.now = (1 << 32) - 300
burst(t, 2, source=0)
assert state(t) == ((1 << 32) - 300, 609, 609, 2, 2) and dropped(t) == 0
cases.append('input_timestamp_crosses_32bit_microsecond_wrap')

path = args.elf or root / 'build/firmware.elf'
receipt = {'result': 'PASS', 'domain': 'ARM_RX_AND_INBOX_WITH_MODELED_UART_CLOCK_POSTING',
           'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'cases': cases,
           'wire_timing': 'NOT_MEASURED', 'responses': 'checked separately by host product test'}
(root / 'build/status-burst-arm-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(json.dumps(receipt, indent=2))
