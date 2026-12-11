"""Decode named 115200 8N1 UART signals from a 1 ns Wokwi VCD.

Produces an extracted UART log and measured wire evidence. MCU counters are
reported separately; neither a decoded packet nor END_REPORT means PASS.
"""
from pathlib import Path
from bisect import bisect_right
import argparse
import hashlib
import json
import re
import statistics


def read_vcd(source):
    names, signals, now = {}, {}, 0
    timescale = None
    lines = iter(source.open())
    for line in lines:
        text = line.strip()
        if text.startswith('$timescale'):
            timescale = text.replace('$timescale', '').replace('$end', '').strip()
            if not timescale:
                timescale = next(lines).strip()
        elif text.startswith('$var'):
            _, _, width, key, name, *_ = text.split()
            if width == '1':
                names[key], signals[key] = name, []
        elif text.startswith('#'):
            now = int(text[1:])
        elif text and text[0] in '01' and text[1:] in signals:
            key, value = text[1:], int(text[0])
            edges = signals[key]
            if edges and edges[-1][0] == now:
                edges[-1] = now, value
            elif not edges or edges[-1][1] != value:
                edges.append((now, value))
    assert timescale and timescale.replace(' ', '') == '1ns', timescale
    return names, signals, now


def decode(edges, baud):
    times = [t for t, _ in edges]
    values = [v for _, v in edges]
    bit = 1e9 / baud
    output, errors = [], []
    previous, until = 1, -1

    def value_at(t):
        index = bisect_right(times, t) - 1
        return values[index] if index >= 0 else 1

    for start, value in edges:
        falling = previous == 1 and value == 0
        previous = value
        if not falling or start < until:
            continue
        byte = sum(value_at(start + (j + 1.5) * bit) << j for j in range(8))
        if value_at(start + 0.5 * bit) != 0 or value_at(start + 9.5 * bit) != 1:
            errors.append({'at_ns': start, 'byte_candidate': byte})
        else:
            output.append((start, byte))
        until = start + 9.7 * bit
    return output, errors


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('input', type=Path)
    parser.add_argument('--output-dir', type=Path, required=True)
    parser.add_argument('--baud', type=int, default=115200)
    args = parser.parse_args()
    names, signals, end = read_vcd(args.input)
    by_name = {name: key for key, name in names.items()}
    tx, tx_errors = decode(signals[by_name['UART_TX']], args.baud)
    # SPI/power-cut diagrams use UART_RX instead of UART_FLOOD.
    flood_present = 'UART_FLOOD' in by_name
    flood, flood_errors = decode(signals[by_name['UART_FLOOD']], args.baud) if flood_present else ([], [])
    rx_present = 'UART_RX' in by_name
    rx, rx_errors = decode(signals[by_name['UART_RX']], args.baud) if rx_present else ([], [])
    text = bytes(byte for _, byte in tx).decode('ascii', errors='replace')
    batches = []
    for at, byte in flood:
        if not batches or at - batches[-1]['last_ns'] > 1000000:
            batches.append({'first_ns': at, 'last_ns': at, 'data': bytearray()})
        batches[-1]['last_ns'] = at
        batches[-1]['data'].append(byte)
    for batch in batches:
        data = bytes(batch.pop('data'))
        batch.update(count=len(data), status_commands=data.count(b'status\n'),
                     is_exact_280_status_bytes=data == b'status\n' * 40,
                     prefix=data[:30].decode('ascii', errors='replace'))
    physical = []
    if 'STRESS_EN' in by_name and 'IMU_TASK' in by_name:
        stress = signals[by_name['STRESS_EN']]
        imu = signals[by_name['IMU_TASK']]
        for index, (start, high) in enumerate(stress[:-1]):
            if not high:
                continue
            stop = stress[index + 1][0]
            starts = [t for t, v in imu if v and start <= t < stop]
            gaps = [(b - a) / 1000 for a, b in zip(starts, starts[1:])]
            physical.append({'start_ns': start, 'end_ns': stop,
                             'duration_s': (stop - start) / 1e9, 'imu_start_edges': len(starts),
                             'imu_start_gap_us_min_median_max': [min(gaps), statistics.median(gaps), max(gaps)] if gaps else []})
    result = {'domain': 'ACTUAL_WOKWI_VCD_WIRE_MEASUREMENT',
              'source_name': args.input.name, 'sha256': hashlib.sha256(args.input.read_bytes()).hexdigest(),
              'duration_s': end / 1e9, 'baud': args.baud,
              'signals': {names[key]: len(edges) for key, edges in signals.items()},
              'flood_channel_captured': flood_present,
              'flood_decoded_bytes': len(flood), 'flood_framing_errors': flood_errors,
              'rx_channel_captured': rx_present,
              'rx_decoded_bytes': len(rx), 'rx_framing_errors': rx_errors,
              'batches': batches, 'tx_decoded_bytes': len(tx), 'tx_framing_errors': tx_errors,
              'build_ids': sorted(set(re.findall(r'src-[0-9a-f]{12}', text))),
              'physical_stress_windows': physical,
              'command_receipts': {c: len(re.findall('CMD received="' + re.escape(c) + '"', text)) for c in sorted(set(re.findall(r'CMD received="([^"]+)"', text)))},
              'verify_lines': re.findall(r'^.*SAVED status=.*$', text, re.M),
              'fatal_lines': re.findall(r'^.*FATAL.*$', text, re.M),
              'report_blocks': re.findall(r'REPORT build=.*?END_REPORT', text, re.S)}
    args.output_dir.mkdir(parents=True, exist_ok=True)
    (args.output_dir / 'uart.log').write_text(text)
    if rx_present:
        (args.output_dir / 'uart-rx.log').write_text(bytes(byte for _, byte in rx).decode('ascii', errors='replace'))
    (args.output_dir / 'wire.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: result[k] for k in ('build_ids', 'duration_s', 'flood_decoded_bytes', 'verify_lines', 'physical_stress_windows')}, indent=2))


if __name__ == '__main__':
    main()
