"""Exercise the actual ARM UART/RX functions with modeled UART flags.

Only the UART register behavior, clock, IRQ accounting, locks, event allocator
and event-post sink are modeled. This does not measure Wokwi execution time.
"""
from pathlib import Path
import argparse
import json
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE, UC_HOOK_MEM_READ, UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3, UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_SP, UC_ARM_REG_PRIMASK

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--elf', type=Path)
args = parser.parse_args()
with (args.elf or root / 'build/firmware.elf').open('rb') as stream:
    elf = ELFFile(stream)
    segments = [(p['p_vaddr'], p.data()) for p in elf.iter_segments() if p['p_type'] == 'PT_LOAD' and p['p_filesz']]
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
uart = 0x40004400
TXE, TC, RXNE = 128, 64, 32
post_name = next(n for n in symbols if n.startswith('QActive_postFromISR_'))

class Target:
    def __init__(self):
        self.u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
        for start, size in ((0x08000000, 0x10000), (0x20000000, 0x10000), (0x40000000, 0x20000), (0xE000E000, 0x1000)):
            self.u.mem_map(start, size)
        for address, data in segments:
            self.u.mem_write(address, data)
        self.u.mem_write(symbols['running'], b'\1')
        self.output = bytearray()
        self.write_depths = []
        self.commands = []
        self.completed = 0
        self.irq_depth = 0
        self.yield_depths = []
        self.alloc = 0x20004000
        self.allocation_count = 0
        self.allocation_limit = None
        self.reject_status = False
        self.source = 0
        self.now = 1000000
        self.real_locks = False
        self.real_irq = False
        self.real_clock = False
        self.external_tick = True
        self.ctrl = 0
        self.lock_calls = 0
        self.irq_calls = 0
        self.pending = 0
        self.phase_read_advance_us = 0
        self.tick_override = None
        if 'lr4_port_nesting' in symbols:
            self.u.mem_write(symbols['lr4_port_nesting'], struct.pack('<I', 0))
        if 'switched_at' in symbols:
            self.u.mem_write(symbols['switched_at'], struct.pack('<Q', self.now))
        self.flags = TXE | TC
        self.flags1 = 0
        self.fifo1 = []
        self.inject_on_enter = None
        self.inject_policy = 'overwrite'
        self.overwritten = 0
        self.rdr1_reads = 0
        self.enabled = (1 << 28) | (1 << 27) | (1 << 7)
        self.u.hook_add(UC_HOOK_MEM_WRITE, self.write)
        self.u.hook_add(UC_HOOK_MEM_READ, self.read)
        stub_names = ('rtos_lock', 'rtos_unlock', 'rtos_irq_enter', 'rtos_irq_exit', 'bsp_now', 'QF_newXFromISR_', post_name)
        stub_names += tuple(n for n in ('clock_read_locked',) if n in symbols)
        for name in stub_names:
            address = symbols[name] & ~1
            self.u.hook_add(UC_HOOK_CODE, self.stub, name, begin=address, end=address)

    def reg(self, offset):
        return struct.unpack('<I', self.u.mem_read(uart + offset, 4))[0]

    def write(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            self.enabled |= value
        elif address == 0xE000E180:
            self.enabled &= ~value
        elif address == 0xE000E200:
            self.pending |= value
        elif address == uart + 40:
            self.output.append(value & 255)
            self.write_depths.append(int.from_bytes(u.mem_read(symbols['lr4_irq_depth'], 4), 'little'))
            self.flags &= ~(TXE | TC)
        elif address == uart + 32:
            self.flags &= ~value
        elif address == 0x40013800 + 32:
            self.flags1 &= ~value
        elif address == 0xE000ED04 and value & (1 << 28):
            depth = int.from_bytes(u.mem_read(symbols['lr4_irq_depth'], 4), 'little') if 'lr4_irq_depth' in symbols else self.irq_depth
            self.yield_depths.append(depth)

    def read(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            u.mem_write(address, struct.pack('<I', self.enabled))
        elif address == 0xE000E010:
            u.mem_write(address, struct.pack('<I', self.ctrl))
            self.ctrl &= ~(1 << 16)
        elif address == symbols.get('uwTick') and self.external_tick:
            tick = self.now // 1000 if self.tick_override is None else self.tick_override
            u.mem_write(address, struct.pack('<I', tick & 0xffffffff))
        elif address == 0xE000E014:
            u.mem_write(address, struct.pack('<I', 47999))
        elif address == 0xE000E018:
            u.mem_write(address, struct.pack('<I', 47999 - (self.now % 1000) * 48))
            self.now += self.phase_read_advance_us
        elif address == uart + 28:
            u.mem_write(address, struct.pack('<I', self.flags))
        elif address == uart + 36:
            self.flags &= ~RXNE
        elif address == 0x40013800 + 28:
            u.mem_write(address, struct.pack('<I', self.flags1))
        elif address == 0x40013800 + 36:
            self.rdr1_reads += 1
            value = self.fifo1.pop(0) if self.fifo1 else 0
            u.mem_write(address, struct.pack('<I', value))
            if not self.fifo1:
                self.flags1 &= ~RXNE

    def stub(self, u, address, size, name):
        result = 0
        if name in ('rtos_lock', 'rtos_unlock'):
            self.lock_calls += 1
            if self.real_locks:
                return
        if name in ('bsp_now', 'clock_read_locked'):
            if self.real_clock:
                return
            result = self.now & 0xffffffff
            u.reg_write(UC_ARM_REG_R1, self.now >> 32)
        elif name == 'rtos_irq_enter':
            self.irq_calls += 1
            if self.real_irq:
                return
            self.irq_depth += 1
            if 'lr4_irq_depth' in symbols:
                u.mem_write(symbols['lr4_irq_depth'], struct.pack('<I', self.irq_depth))
            if self.inject_on_enter is not None:
                self.overwritten += len(self.fifo1)
                if self.fifo1 and self.inject_policy == 'retain_old':
                    self.flags1 |= 8  # Hardware-style overrun retains unread RDR.
                else:
                    self.fifo1 = [self.inject_on_enter]
                self.flags1 |= RXNE
                self.inject_on_enter = None
        elif name == 'rtos_irq_exit':
            self.irq_calls += 1
            if self.real_irq:
                return
            self.irq_depth -= 1
            if 'lr4_irq_depth' in symbols:
                u.mem_write(symbols['lr4_irq_depth'], struct.pack('<I', self.irq_depth))
        elif name == 'QF_newXFromISR_':
            if self.allocation_limit is None or self.allocation_count < self.allocation_limit:
                result = self.alloc
                u.mem_write(self.alloc, b'\0' * 80)
                self.alloc += 80
                self.allocation_count += 1
        elif name == post_name:
            wake = u.reg_read(UC_ARM_REG_R3)
            if 0x20000000 <= wake < 0x20010000:
                u.mem_write(wake, struct.pack('<I', 1))
            event = u.reg_read(UC_ARM_REG_R1)
            if event == symbols.get('available'):
                if self.reject_status:
                    u.reg_write(UC_ARM_REG_R0, 0)
                    u.reg_write(UC_ARM_REG_PC, u.reg_read(UC_ARM_REG_LR))
                    return
                self.commands.append(('status', bytes([self.source, 0])))
            elif event >= 0x20004000:
                line = bytes(u.mem_read(event + 16, 48)).split(b'\0', 1)[0].decode()
                self.commands.append((line, bytes(u.mem_read(event + 64, 2))))
            else:
                self.completed += 1
            result = 1
        u.reg_write(UC_ARM_REG_R0, result)
        u.reg_write(UC_ARM_REG_PC, u.reg_read(UC_ARM_REG_LR))

    def call(self, name, *arguments):
        if name == 'USART2_IRQHandler':
            self.pending &= ~(1 << 28)
        for reg, arg in zip((UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3), arguments):
            self.u.reg_write(reg, arg)
        self.u.reg_write(UC_ARM_REG_SP, 0x20003000)
        self.u.reg_write(UC_ARM_REG_LR, 0x0800FFF1)
        self.u.emu_start(symbols[name] | 1, 0x0800FFF0, count=100000)
        assert self.u.reg_read(UC_ARM_REG_PC) == 0x0800FFF0, name
        return self.u.reg_read(UC_ARM_REG_R0)

    def frame(self, text):
        self.u.mem_write(0x20008000, text + b'\0')
        self.call('board_uart_send_frame', 0x20008000)

    def receive(self, byte, source=0):
        self.source = source
        port = uart if source == 0 else 0x40013800
        if source == 0:
            self.flags |= RXNE
        else:
            self.flags1 = RXNE
            self.fifo1 = [byte]
        self.u.mem_write(port + 28, struct.pack('<I', RXNE))
        self.u.mem_write(port + 36, struct.pack('<I', byte))
        # Direct receive call makes full-speed input bursts deterministic.
        if 'receive' in symbols:
            self.call('receive', port, source, 0x20009000)
        else:
            # The new parser receives an already-read byte, as the ISR does.
            if source == 0:
                self.flags &= ~RXNE
            else:
                self.flags1 &= ~RXNE
                self.fifo1.clear()
                if 'bsp_rx_gate' in symbols:
                    # Parser-only tests model the preceding raw capture.
                    n = int.from_bytes(self.u.mem_read(symbols['received'], 4), 'little')
                    self.u.mem_write(symbols['received'], struct.pack('<I', n + 1))
                    if not self.u.mem_read(symbols['rx'] + 64 + 56, 1)[0]:
                        self.u.mem_write(symbols['rx'] + 64 + 48, struct.pack('<Q', self.now))
            self.call('receive_byte', port, source, 0x20009000, RXNE | (byte << 8))

    def pump(self):
        for _ in range(1000):
            if not self.reg(0) & (TXE | TC):
                return
            self.flags = TXE | TC
            self.call('USART2_IRQHandler')
        raise AssertionError('UART did not drain')

