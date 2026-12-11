"""Draw the first actual impact marker and its surrounding GPIO activity."""
import argparse
import importlib.util
import json
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--input-dir", type=Path, default=ROOT / ("upload" if (ROOT / "upload").exists() else "raw"))
parser.add_argument("--out", type=Path, default=ROOT / ("lr3_finalize/impact_analysis" if (ROOT / "lr3_finalize").exists() else "analysis/impact_analysis"))
args = parser.parse_args()
OUT = args.out
summary = json.loads((OUT / "summary.json").read_text())
metrics_path = Path(__file__).with_name("analyze_metrics.py")
if not metrics_path.exists():
    metrics_path = ROOT / "lr3_analysis/tools/analyze_metrics.py"
spec = importlib.util.spec_from_file_location("metrics", metrics_path)
metrics = importlib.util.module_from_spec(spec)
spec.loader.exec_module(metrics)


def intervals(trace):
    active = None
    for t, level in trace:
        if level:
            active = t
        elif active is not None:
            yield active, t
            active = None


plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 11.5, "axes.titlesize": 12.5, "axes.labelsize": 11.5})
fig, axes = plt.subplots(2, 1, figsize=(8.1, 5.0))
for ax, scenario, limits in zip(axes, ("s1", "s3"), ((-15, 65), (-120, 350)), strict=True):
    row = summary["runs"][scenario]["pulse_rows"][0]
    origin = row["marker_on_vcd_us"]
    signals, _ = metrics.read_vcd(args.input_dir / f"impact-{scenario}.vcd")
    ax.broken_barh([(0, 40)], (2.7, 0.6), facecolors="#6b9eb3", edgecolors="#426d80", linewidth=0.6)
    for channel, y, color in (("IMU_TASK", 2, "#6f6f6f"), ("LONG_TASK", 1, "#333333")):
        for start, end in intervals(signals[channel]):
            a, b = (start-origin)/1000, (end-origin)/1000
            if a < limits[1] and b > limits[0]:
                ax.broken_barh([(a, b-a)], (y-0.3, 0.6), facecolors=color)
    if row["detected"]:
        latency = row["product_uart_latency_us"] / 1000
        ax.plot([latency], [0], marker="v", markersize=7, color="#174c6b")
        ax.annotate(f"{latency:.3f} мс".replace(".", ","), (latency, 0), (latency+9, 0.02), va="center", fontsize=11)
    else:
        ax.text(0, 0, "IMPACT не зареєстровано", va="center", fontsize=11)
        duration = (row["flash_end_vcd_us"] - row["flash_start_vcd_us"]) / 1000
        ax.text(130, 1, f"Flash {duration:.3f} мс".replace(".", ","), color="white", ha="center", va="center", fontsize=11)
    ax.axvline(0, color="#638897", linestyle=":", linewidth=0.9, zorder=0)
    ax.axvline(40, color="#638897", linestyle=":", linewidth=0.9, zorder=0)
    ax.set_yticks([3, 2, 1, 0], ["Маркер удару", "IMU_TASK", "LONG_TASK", "UART EVENT"])
    ax.tick_params(axis="y", length=0, pad=9)
    ax.set_ylim(-0.5, 3.6)
    ax.set_xlim(*limits)
    ax.set_title(f"{scenario.upper()}  Перший із 30 імпульсів", loc="left", pad=8)
    ax.set_xlabel("Час від початку маркера, мс", labelpad=6)
    ax.grid(axis="x", color="#dddddd", linewidth=0.6)
    ax.set_axisbelow(True)
    for side in ("left", "right", "top"):
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color("#bbbbbb")
fig.subplots_adjust(left=0.235, right=0.985, top=0.93, bottom=0.1, hspace=0.70)
path = OUT / "impact-timeline.png"
fig.savefig(path, dpi=220, facecolor="white")
plt.close(fig)
print(path)
