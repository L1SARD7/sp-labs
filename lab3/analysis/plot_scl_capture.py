"""Plot actual I2C scope durations around the captured SCL low interval."""
import argparse
import csv
import json
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--out", type=Path, default=ROOT / ("lr3_finalize/scl_analysis" if (ROOT / "lr3_finalize").exists() else "analysis/scl_analysis"))
args = parser.parse_args()
OUT = args.out
data = json.loads((OUT / "summary.json").read_text())
rows = list(csv.DictReader((OUT / "imu-scopes.csv").open()))
on, off = (data["scl_low"][key]/1e6 for key in ("begin_vcd_us", "end_vcd_us"))
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 11.5})
fig, ax = plt.subplots(figsize=(8.1, 2.25))
ax.axvspan(on, off, color="#e5edf0", zorder=0)
for row in rows:
    x = float(row["start_vcd_us"]) / 1e6
    if not 1.5 <= x <= 6.55:
        continue
    y = float(row["duration_us"]) / 1000
    failed = row["fully_inside_scl_low"] == "True"
    ax.plot(x, y, ".", color="#a14f41" if failed else "#3b5967", markersize=3.6)
ax.text((on+off)/2, 14.6, "SCL утримується на GND", ha="center", va="center", fontsize=11)
ax.annotate("3,742 мс", xy=(2.534, 3.74175), xytext=(2.75, 8.8),
            arrowprops={"arrowstyle":"-", "color":"#a14f41", "linewidth":0.8},
            color="#803f35", fontsize=11)
ax.annotate("15,053 мс", xy=(4.8543205, 15.053), xytext=(5.25, 12.8),
            arrowprops={"arrowstyle":"-", "color":"#3b5967", "linewidth":0.8},
            color="#3b5967", fontsize=11)
ax.axvline(on, color="#8c9ba1", linestyle=":", linewidth=0.8)
ax.axvline(off, color="#8c9ba1", linestyle=":", linewidth=0.8)
ax.set_xlim(1.5, 6.55)
ax.set_ylim(0, 16.5)
ax.set_xlabel("Час VCD, с", labelpad=4)
ax.set_ylabel("IMU_TASK, мс", labelpad=6)
ax.set_yticks([0, 4, 8, 12, 16])
ax.grid(axis="y", color="#d8d8d8", linewidth=0.6)
ax.set_axisbelow(True)
for side in ("top", "right"):
    ax.spines[side].set_visible(False)
for side in ("bottom", "left"):
    ax.spines[side].set_color("#aaaaaa")
fig.subplots_adjust(left=0.12, right=0.985, top=0.96, bottom=0.29)
output = OUT / "scl-blocking.png"
fig.savefig(output, dpi=220, facecolor="white")
plt.close(fig)
print(output)
