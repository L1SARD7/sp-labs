"""Measure a manual I2C clamp and Sensor request edges from a Wokwi VCD.

These are physical wall intervals. A failed request includes queueing, clock
stretch waiting and dispatch; it does not isolate the driver's stretch limit.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import statistics

from decode_lr5_uart_vcd import read_vcd, decode


def analyze(source, line_name):
    names, signals, _ = read_vcd(source)
    by_name = {name: signals[key] for key, name in names.items()}
    line = by_name[line_name]
    holds = [(a, b) for (a, v), (b, w) in zip(line, line[1:])
             if v == 0 and w == 1 and b - a >= 100_000_000]
    if not holds:
        raise ValueError("No completed continuous low interval of at least 100 ms")
    low_start, release = max(holds, key=lambda interval: interval[1] - interval[0])
    imu = by_name['IMU_TASK']
    next_start = next((t for t, v in imu if v and t >= release), None)
    first_end = next((t for t, v in imu if not v and t >= release), None)
    inside = [(a, b) for (a, v), (b, w) in zip(imu, imu[1:])
              if v and not w and low_start <= a < b <= release]
    completed_during_hold = [(a, b) for (a, v), (b, w) in zip(imu, imu[1:])
                             if v and not w and low_start < b < release]
    durations = [(b - a) / 1000 for a, b in inside]
    tx, errors = decode(by_name['UART_TX'], 115200)
    if any(error['at_ns'] != 0 for error in errors):
        raise ValueError("UART framing error after initialization")
    text = bytes(v for _, v in tx).decode('ascii', errors='replace')
    events = [{'text': m.group(), 'first_bit_ns': tx[m.start()][0],
               'last_stop_ns': round(tx[m.end() - 1][0] + 10e9 / 115200)}
              for m in re.finditer(r'EVENT seq=\d+[^\r\n]+', text)]
    return {
        'domain': 'ACTUAL_WOKWI_VCD_PHYSICAL_EDGE_MEASUREMENT',
        'source_name': source.name,
        'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
        'line': line_name,
        'low_start_ns': low_start,
        'release_rise_ns': release,
        'continuous_low_s': (release - low_start) / 1e9,
        'next_imu_start_ns': next_start,
        'first_imu_completion_after_release_ns': first_end,
        'release_to_next_imu_start_us': (next_start - release) / 1000 if next_start is not None else None,
        'release_to_first_imu_completion_us': (first_end - release) / 1000 if first_end is not None else None,
        'line_rises_release_through_first_imu_completion':
            sum(1 for t, v in line if v and release <= t <= first_end) if first_end is not None else None,
        'imu_requests_ending_during_hold': len(completed_during_hold),
        'imu_intervals_fully_inside_low': len(inside),
        'imu_request_wall_us_fully_inside_low': {
            'min': min(durations), 'median': statistics.median(durations), 'max': max(durations)
        } if durations else None,
        'uart_event_wire_times': events,
        'caveats': [
            'The first completion after release is a Sensor request interval, not an independently decoded successful I2C payload. Correlate with UART MPU_RECOVERED.',
            'If the clamp was applied while the line was already low, its exact action occurs after the last observable falling edge; no exact manual-action timestamp is claimed.',
            'Request durations include queueing, stretch deadline, tick rounding and dispatch; they do not isolate raw electrical timeout.',
            'UART first output bit is after event generation and text scheduling; its delay is not the internal recovery timestamp.',
        ],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', type=Path)
    parser.add_argument('--line', choices=('SCL', 'SDA'), default='SCL')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    result = analyze(args.input, args.line)
    args.output.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
