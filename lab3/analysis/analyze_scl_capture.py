"""Measure SCL fault/recovery using one VCD clock and decode its UART."""
import argparse
import csv
import hashlib
import importlib.util
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--input-dir", type=Path, default=ROOT / ("upload" if (ROOT / "upload").exists() else "raw"))
parser.add_argument("--out", type=Path, default=ROOT / ("lr3_finalize/scl_analysis" if (ROOT / "lr3_finalize").exists() else "analysis/scl-rerun"))
args = parser.parse_args()
OUT = args.out
OUT.mkdir(parents=True, exist_ok=True)
metrics_path = Path(__file__).with_name("analyze_metrics.py")
if not metrics_path.exists():
    metrics_path = ROOT / "lr3_analysis/tools/analyze_metrics.py"
spec = importlib.util.spec_from_file_location("metrics", metrics_path)
metrics = importlib.util.module_from_spec(spec)
spec.loader.exec_module(metrics)


def spans(trace, active):
    result = []
    start = None
    for time, level in trace:
        if level == active:
            start = time
        elif start is not None:
            result.append((start, time))
            start = None
    return result


def summary(values):
    return {key: round(value, 6) if isinstance(value, float) else value for key, value in metrics.summarize(values).items()}


def events(text, decoded=None, kind="EVENT"):
    pattern = rf"\b{kind} seq=(\d+) t_ms=(\d+) type=(MPU_FAULT|MPU_RECOVERED) value=(-?\d+) crc=(OK|BAD)"
    found = []
    for match in re.finditer(pattern, text):
        row = {"seq": int(match[1]), "t_ms": int(match[2]), "type": match[3], "value": int(match[4]), "crc": match[5]}
        if decoded is not None:
            row["first_uart_bit_vcd_us"] = decoded[match.start()][0]
        found.append(row)
    return found


log = args.input_dir / "scl-timeout.log"
vcd = args.input_dir / "scl-timeout.vcd"
console = log.read_text(encoding="utf-8-sig")
signals, resolution = metrics.read_vcd(vcd)
decoded = metrics.decode_uart(signals["UART_TX"])
uart = bytes(b for _, b in decoded).decode("ascii", errors="replace")
(OUT / "uart-decoded.log").write_text(uart, encoding="utf-8")
low = spans(signals["SCL"], 0)
held = [(a, b) for a, b in low if b-a > 10_000]
assert len(held) == 1, held
assert max(t for trace in signals.values() for t, value in trace) > 1_000_000
clamp_on, clamp_off = held[0]
imu = spans(signals["IMU_TASK"], 1)
products = events(console)
physical = events(uart, decoded)
assert len(products) == len(physical) == 2
assert products == [{key: value for key, value in row.items() if key != "first_uart_bit_vcd_us"} for row in physical]
assert [row["type"] for row in products] == ["MPU_FAULT", "MPU_RECOVERED"]
assert [row["value"] for row in products] == [2, 0]
assert all(row["crc"] == "OK" for row in products)
assert products == events(console, kind="RECORD")
raw_reports = metrics.parse_reports(re.sub(r"(?m)^> ", "", console))
decoded_reports = metrics.parse_reports(re.sub(r"(?m)^> ", "", uart))


def without_lines(report):
    return {key: value for key, value in report.items() if key != "lines"}


assert len(raw_reports) == len(decoded_reports) == 2
assert [without_lines(r) for r in raw_reports] == [without_lines(r) for r in decoded_reports]
boot_builds = set(re.findall(r"\bBOOT lab=\d+ build=([^ \r\n]+)", console))
assert len(boot_builds) == 1
build = next(iter(boot_builds))
assert all(r["build"] == build for r in raw_reports)
report_matches = list(re.finditer(r"\bREPORT build=", uart))
assert len(report_matches) == 2
final_report_start = decoded[report_matches[-1].start()][0]
period_command = re.search(r'CMD received="period 20"', uart)
assert period_command is not None
period_command_end = decoded[period_command.end()-1][0]
guard = 100_000
windows = {
    "normal_before": (max(period_command_end + guard, 1_500_000), clamp_on-guard),
    "scl_low_stable": (clamp_on+guard, clamp_off-guard),
    "normal_after": (clamp_off+guard, final_report_start-guard),
}
phase_stats = {}
for phase, (begin, end) in windows.items():
    durations = [b-a for a, b in imu if a >= begin and b <= end]
    assert len(durations) >= 30, (phase, len(durations))
    phase_stats[phase] = {"window_begin_vcd_us": begin, "window_end_vcd_us": end, "duration_us": summary(durations)}
all_held = [(a, b) for a, b in imu if a >= clamp_on and b <= clamp_off]
counter_matches_complete_held_scopes = len(all_held) == raw_reports[-1]["counts"]["sensor_errors"]
first_three = all_held[:3]
retry_after_three = all_held[3:]
post_release_before_event = [(a, b) for a, b in imu if a >= clamp_off and b <= physical[1]["first_uart_bit_vcd_us"]]
recovery_scopes = [{"start_vcd_us": a, "end_vcd_us": b, "duration_us": b-a} for a, b in post_release_before_event]
rows = []
for index, (begin, end) in enumerate(imu):
    phase = next((name for name, (a, b) in windows.items() if begin >= a and end <= b), "outside_guarded_windows")
    rows.append({"scope": index+1, "start_vcd_us": begin, "end_vcd_us": end, "duration_us": round(end-begin, 6), "phase": phase, "fully_inside_scl_low": begin >= clamp_on and end <= clamp_off})
with (OUT / "imu-scopes.csv").open("w", encoding="utf-8", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=list(rows[0]))
    writer.writeheader()
    writer.writerows(rows)

result = {
    "build": build,
    "source_log": str(log), "source_vcd": str(vcd),
    "log_sha256": hashlib.sha256(log.read_bytes()).hexdigest(),
    "vcd_sha256": hashlib.sha256(vcd.read_bytes()).hexdigest(),
    "vcd_resolution_us": resolution,
    "scope": "D0 is actual SCL, D2 IMU_TASK is I2C-only. Delays are within one VCD timebase. UART response is first start bit of its EVENT line, not the start of another task.",
    "scl_low": {"begin_vcd_us": clamp_on, "end_vcd_us": clamp_off, "duration_us": clamp_off-clamp_on},
    "other_scl_low_width_max_us": max(b-a for a, b in low if (a, b) != held[0]),
    "guard_us": guard,
    "phase_stats": phase_stats,
    "all_i2c_scopes_fully_inside_scl_low": summary([b-a for a, b in all_held]),
    "complete_held_scopes_match_sensor_error_counter": counter_matches_complete_held_scopes,
    "first_three_failed_reads_us": [round(b-a, 6) for a, b in first_three],
    "retry_after_third_failure_us": summary([b-a for a, b in retry_after_three]),
    "journal_fault_to_recovered_interval_us": (products[1]["t_ms"]-products[0]["t_ms"])*1000,
    "uart_fault_to_recovered_interval_us": physical[1]["first_uart_bit_vcd_us"]-physical[0]["first_uart_bit_vcd_us"],
    "uart_events": physical,
    "log_records": products,
    "fault_assertion_to_uart_event_us": physical[0]["first_uart_bit_vcd_us"]-clamp_on,
    "scl_release_to_uart_recovered_us": physical[1]["first_uart_bit_vcd_us"]-clamp_off,
    "recovery_i2c_scopes_before_uart_event": recovery_scopes,
    "foreground_loop_starts_during_scl_low": sum(clamp_on <= t < clamp_off and level == 1 for t, level in signals["LOOP"]),
    "reports": raw_reports,
    "all_reports_match_vcd_uart": True,
    "all_fault_events_and_records_match_vcd_uart": True,
    "ntc_status": re.findall(r"STATUS [^\n]*mpu=(\w+)[^\n]*ntc=(\w+) temp_c10=(-?\d+)", console),
    "vcd_last_transition_us": max(t for trace in signals.values() for t, value in trace),
    "interpretation": "In the bare-metal baseline, HAL_GetTick has 1 ms ticks and clock_high waits for delta>=2; elapsed wall time depends on tick phase. First three failed reads can wait both in start_condition and in unconditional stop_condition; after the third failure mpu_ready=false and initialize_mpu retries only i2c_gpio_start until the wire recovers. Report all complete scopes within SCL=0 and separately the guarded stable retry window; do not omit initial longer scopes from the maximum. A GPIO I2C scope includes surrounding work and must not be labeled an exact 2.000 ms individual clock_high call. Verify this code interpretation when analyzing another build."
}
(OUT / "summary.json").write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
short = {key: result[key] for key in ("scl_low", "phase_stats", "all_i2c_scopes_fully_inside_scl_low", "first_three_failed_reads_us", "retry_after_third_failure_us", "fault_assertion_to_uart_event_us", "scl_release_to_uart_recovered_us", "recovery_i2c_scopes_before_uart_event", "foreground_loop_starts_during_scl_low", "all_reports_match_vcd_uart")}
print(json.dumps(short, ensure_ascii=False, indent=2))
