"""Match controlled impact markers to actual UART and task GPIO evidence."""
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
parser.add_argument("--out", type=Path, default=ROOT / ("lr3_finalize/impact_analysis" if (ROOT / "lr3_finalize").exists() else "analysis/impact-rerun"))
args = parser.parse_args()
OUT = args.out
OUT.mkdir(exist_ok=True, parents=True)
metrics_path = Path(__file__).with_name("analyze_metrics.py")
if not metrics_path.exists():
    metrics_path = ROOT / "lr3_analysis/tools/analyze_metrics.py"
spec = importlib.util.spec_from_file_location("metrics", metrics_path)
metrics = importlib.util.module_from_spec(spec)
spec.loader.exec_module(metrics)


def intervals(trace, level):
    result = []
    active = None
    for time, value in trace:
        if value == level:
            active = time
        elif active is not None:
            result.append((active, time))
            active = None
    return result


def stats(values):
    return {k: round(v, 6) if isinstance(v, float) else v for k, v in metrics.summarize(values).items()}


def event_rows(text, decoded=None):
    pattern = r"\bEVENT seq=(\d+) t_ms=(\d+) type=IMPACT value=(-?\d+) crc=(\w+)"
    result = []
    for match in re.finditer(pattern, text):
        row = dict(seq=int(match[1]), t_ms=int(match[2]), value=int(match[3]), crc=match[4])
        if decoded is not None:
            row["uart_first_character_vcd_us"] = decoded[match.start()][0]
        result.append(row)
    return result


summary = {"build": "src-a44612f2dea3", "marker_scope": "Simulator set-control marker; not MPU DRDY. Product response is the first UART start bit of its EVENT line. REACT is the separate PA9 probe response, not the product impact.", "runs": {}}
for scenario in ("s1", "s3"):
    raw_log = args.input_dir / f"impact-{scenario}.log"
    raw_vcd = args.input_dir / f"impact-{scenario}.vcd"
    console = raw_log.read_text(encoding="utf-8-sig")
    signals, resolution = metrics.read_vcd(raw_vcd)
    decoded = metrics.decode_uart(signals["UART_TX"])
    uart = bytes(b for _, b in decoded).decode("ascii", errors="replace")
    (OUT / f"{scenario}-uart-decoded.log").write_text(uart, encoding="utf-8")
    marker = [(a, b) for a, b in intervals(signals["IMPACT_MARK_LOW"], 0) if a > 1_000_000]
    imu = intervals(signals["IMU_TASK"], 1)
    flash = intervals(signals["LONG_TASK"], 1)
    assert len(marker) == 30
    assert all(abs((b-a) - 40_000) < 0.001 for a, b in marker)
    events = event_rows(console)
    physical_events = event_rows(uart, decoded)
    assert events == [{k: v for k, v in event.items() if k != "uart_first_character_vcd_us"} for event in physical_events]
    reports = metrics.parse_reports(re.sub(r"(?m)^> ", "", console))
    decoded_reports = metrics.parse_reports(re.sub(r"(?m)^> ", "", uart))
    assert reports == decoded_reports
    assert all(report["build"] == summary["build"] for report in reports)
    rows = []
    for index, (begin, end) in enumerate(marker):
        next_begin = marker[index + 1][0] if index + 1 < len(marker) else end + 1_000_000
        matching = [event for event in physical_events if begin <= event["uart_first_character_vcd_us"] < next_begin]
        assert len(matching) <= 1
        overlaps = [(a, b) for a, b in flash if a < end and b > begin]
        covered = [p for p in overlaps if p[0] <= begin and end <= p[1]]
        imu_overlaps = [(a, b) for a, b in imu if a < end and b > begin]
        row = {
            "pulse": index + 1,
            "marker_on_vcd_us": round(begin, 6),
            "marker_off_vcd_us": round(end, 6),
            "width_us": round(end - begin, 6),
            "detected": bool(matching),
            "flash_full_cover": bool(covered),
            "flash_overlap_us": round(sum(min(end, b) - max(begin, a) for a, b in overlaps), 6),
            "imu_read_overlap_n": len(imu_overlaps),
            "first_uart_event_vcd_us": round(matching[0]["uart_first_character_vcd_us"], 6) if matching else None,
            "product_uart_latency_us": round(matching[0]["uart_first_character_vcd_us"] - begin, 6) if matching else None,
            "flash_start_vcd_us": round(covered[0][0], 6) if covered else None,
            "flash_end_vcd_us": round(covered[0][1], 6) if covered else None,
        }
        rows.append(row)
    with (OUT / f"{scenario}-pulses.csv").open("w", encoding="utf-8", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    save_comparison = metrics.pair_saves(signals, re.sub(r"(?m)^> ", "", uart))
    # serial log parsing is exact for REPORT and product events; raw newlines
    # can differ between the serial bridge and UART decoding.
    probes = [int(x) for x in re.findall(r"\bEVT[^\n]*latency_us=(\d+)", console)]
    run = {
        "raw_log": str(raw_log), "raw_vcd": str(raw_vcd),
        "log_sha256": hashlib.sha256(raw_log.read_bytes()).hexdigest(),
        "vcd_sha256": hashlib.sha256(raw_vcd.read_bytes()).hexdigest(),
        "resolution_us": resolution,
        "markers": len(marker), "marker_width_us": stats([b-a for a, b in marker]),
        "marker_period_us": stats([marker[i+1][0]-marker[i][0] for i in range(len(marker)-1)]),
        "detected_impacts": len(events), "missed_impacts": len(marker)-len(events),
        "product_uart_latency_us": stats([row["product_uart_latency_us"] for row in rows if row["detected"]]),
        "pulses_fully_inside_flash": sum(row["flash_full_cover"] for row in rows),
        "pulses_with_imu_read_overlap": sum(bool(row["imu_read_overlap_n"]) for row in rows),
        "all_report_fields_match_uart_vcd": True,
        "all_product_events_match_uart_vcd": True,
        "reports": reports,
        "verify": re.findall(r"SAVED status=(\w+) generation=(\d+) records=(\d+)", console),
        "flash_scope_all_pulses_us": stats([b-a for a, b in flash]),
        "save_comparison": save_comparison,
        "probe_latency_with_fixture_us": stats(probes),
        "pulse_rows": rows,
        "vcd_first_us": min(t for trace in signals.values() for t, v in trace),
        "vcd_last_transition_us": max(t for trace in signals.values() for t, v in trace),
    }
    summary["runs"][scenario] = run

(OUT / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
short = {}
for scenario, run in summary["runs"].items():
    short[scenario] = {k: run[k] for k in ("markers", "marker_width_us", "marker_period_us", "detected_impacts", "missed_impacts", "product_uart_latency_us", "pulses_fully_inside_flash", "pulses_with_imu_read_overlap", "all_report_fields_match_uart_vcd", "verify")}
    short[scenario]["first_pulse"] = run["pulse_rows"][0]
    short[scenario]["last_pulse"] = run["pulse_rows"][-1]
print(json.dumps(short, ensure_ascii=False, indent=2))
