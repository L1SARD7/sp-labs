"""Timestamp order must not turn accepted UART commands into lost bytes.

Runs the linked aggregation and lock code; UART/clock/posting are modeled.
Python min/max/sum are the independent reference. No Wokwi timing claim.
"""
from arm_uart_model import *
import hashlib, random

def put(t, stamps):
    for at in stamps:
        t.now = at
        for byte in b'status\n':
            t.receive(byte, source=1)

def read(t):
    fmt, width = ('<QIIHB', 19) if args.elf else ('<QQIHB', 23)
    return struct.unpack(fmt, t.u.mem_read(symbols['inbox'], width))

def dropped(t):
    return int.from_bytes(t.u.mem_read(symbols['dropped'], 4), 'little')

def target():
    t = Target()
    t.real_locks = True
    t.source = 1
    return t

path = args.elf or root / 'build/firmware.elf'
if args.elf:
    t = target()
    put(t, [1000900, 1000500])
    assert read(t)[3:] == (1, 1) and dropped(t) == 7
    result = {'result': 'EXPECTED_FAILURE_REPRODUCED',
              'domain': 'ACTUAL_ARM_PREVIOUS_BATCH_WITH_MODELED_POSTING_NOT_WOKWI',
              'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
              'valid_input_requests': 2, 'accepted': 1, 'rejected_bytes': 7,
              'cause': 'Unsigned delta rejects a valid origin400us earlier than the prior origin.'}
    (root / 'build/status-batch-legacy-validation.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))
    raise SystemExit(0)

vectors = [[1000000], [1000000]*5, [1000900, 1000500],
           [1000900, 1000500, 1001200, 1000700],
           [(1 << 32)-100, (1 << 32)+50, (1 << 32)-200],
           [(1 << 48)+900, (1 << 48)+500, (1 << 48)+700],
           [1000, 1000+0xffffffff, 1000+0xffffffff],
           [1000+0xffffffff, 1000, 1000+0xffffffff]]
rng = random.Random(34)
for _ in range(120):
    base = rng.randrange(1 << 50)
    vector = [base+rng.randrange(40000) for _ in range(rng.randrange(1, 129))]
    rng.shuffle(vector)
    vectors.append(vector)

for stamps in vectors:
    t = target()
    put(t, stamps)
    first, total, last, count, pending = read(t)
    lo, hi = min(stamps), max(stamps)
    assert (first, total, last, count, pending) == (
        lo, sum(at-lo for at in stamps), hi-lo, len(stamps), len(stamps)), stamps
    assert dropped(t) == 0
    now = hi+1000
    oldest = now-first
    assert oldest-last == min(now-at for at in stamps)
    assert oldest == max(now-at for at in stamps)
    assert oldest*count-total == sum(now-at for at in stamps)

t = target()
put(t, [1000, 1000+(1 << 32)])
assert read(t) == (1000, 0, 0, 1, 1) and dropped(t) == 7
t = target()
put(t, [1000+(1 << 32), 1000])
assert read(t) == (1000+(1 << 32), 0, 0, 1, 1) and dropped(t) == 7
t = target()
put(t, [1000]*129)
assert read(t)[3:] == (128, 128) and dropped(t) == 7

result = {'result': 'PASS',
          'domain': 'ACTUAL_ARM_BATCH_AND_LOCKS_WITH_PYTHON_MIN_MAX_SUM_REFERENCE_NOT_WOKWI',
          'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
          'permutation_and_boundary_vectors': len(vectors),
          'latency_extrema_and_sum_exact': True, 'offset_sum_bits': 64,
          'unrepresentable_forward_and_reverse_span_rejected': True,
          'capacity': 128, 'one_rejected_request_bytes': 7, 'static_batch_bytes': 24}
(root / 'build/status-batch-arm-validation.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
