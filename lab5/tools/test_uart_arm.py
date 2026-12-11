"""UART parser/echo regressions on the actual linked ARM image."""
from arm_uart_model import *

cases = []
def passed(name):
    cases.append(name)
    print(name, 'PASS')

t = Target()
initial_irqs = t.enabled
t.u.reg_write(UC_ARM_REG_PRIMASK, 1)
t.frame(b'FIRST\r\n')
assert t.enabled == initial_irqs
assert t.u.reg_read(UC_ARM_REG_PRIMASK) == 1
t.u.reg_write(UC_ARM_REG_PRIMASK, 0)
t.pump()
assert bytes(t.output) == b'FIRST\r\n' and t.completed == 1
passed('first_frame_preserves_all_irq_enable_bits_and_primask')
assert t.yield_depths and all(depth > 0 for depth in t.yield_depths), t.yield_depths
passed('yield_requested_before_irq_tracking_ends')
t = Target()
t.enabled &= ~(1 << 28)
initial_irqs = t.enabled
t.frame(b'WAIT\r\n')
assert t.enabled == initial_irqs
passed('uart_already_disabled_stays_disabled')

t = Target()
for index, byte in enumerate(b'status'):
    t.receive(byte)
    t.pump()
    assert bytes(t.output) == b'status'[:index + 1]
assert bytes(t.output) == b'status' and not t.commands and t.completed == 0
passed('visible_before_enter_no_spurious_completion')
t.receive(13)
t.receive(10)
t.pump()
assert t.commands == [('status', b'\0\0')] and bytes(t.output) == b'status\r\n'
passed('single_command_for_crlf')

t = Target()
for byte in b'statux\x7fs\r':
    t.receive(byte)
    t.pump()
assert bytes(t.output) == b'statux\b \bs\r\n'
assert t.commands == [('status', b'\0\0')]
passed('backspace_edits_input_and_screen')

t = Target()
for byte in b'bad\x15STATUS\r':
    t.receive(byte)
    t.pump()
assert bytes(t.output) == b'bad\r\x1b[K> status\r\n'
assert t.commands == [('status', b'\0\0')]
passed('clear_line_and_uppercase_normalization')

t = Target()
frame = b'REPORT ' + b'x' * 182 + b'\r\n'
t.frame(frame)
for byte in b'period 20\r':
    t.receive(byte)
t.pump()
assert bytes(t.output) == frame + b'period 20\r\n'
assert t.commands == [('period 20', b'\0\0')] and t.completed == 1
passed('echo_follows_intact_report_frame')

t = Target()
for byte in b'status\r':
    t.receive(byte)
t.frame(b'CMD received="status"\r\n')
t.pump()
assert bytes(t.output) == b'status\r\nCMD received="status"\r\n'
assert t.commands == [('status', b'\0\0')] and t.completed == 1
t.frame(b'STATUS OK\r\n')
t.pump()
assert bytes(t.output).endswith(b'STATUS OK\r\n') and t.completed == 2
passed('pending_echo_and_newline_finish_before_reply')

t = Target()
t.frame(b'BUSY\r\n')
for byte in b'a' * 47 + b'\r':
    t.receive(byte)
t.pump()
assert bytes(t.output) == b'BUSY\r\n' + b'a' * 47 + b'\r\n'
assert t.commands == [('a' * 47, b'\0\0')]
assert bytes(t.u.mem_read(symbols['echo_lost'], 1)) == b'\0'
passed('maximum_input_line_during_output')

t = Target()
for byte in b'b' * 47 + b'\x08' * 47 + b'status\r':
    t.receive(byte)
t.pump()
assert t.commands == [('status', b'\0\0')]
assert bytes(t.u.mem_read(symbols['echo_lost'], 1)) != b'\0'
t.frame(b'NEXT\r\n')
t.pump()
assert bytes(t.output).endswith(b'NEXT\r\n') and t.completed == 1
passed('bounded_echo_overflow_preserves_command_and_next_frame')

t = Target()
for byte in b'status\r':
    t.receive(byte, source=1)
t.pump()
assert not t.output and t.commands == [('status', b'\1\0')]
passed('fixture_uart_does_not_echo')

manifest = json.loads((root / 'build/lr5-variants.json').read_text())
(root / 'build/uart-arm-validation.json').write_text(json.dumps({
    'result': 'PASS', 'domain': 'ARM_INSTRUCTION_EMULATION_WITH_MODELED_UART_AND_EVENT_SINK',
    'build_id': manifest['variants']['normal']['build_id'], 'cases': cases,
    'mcu_timing_test': False,
}, indent=2) + '\n')
