#!/usr/bin/env python3
"""Decode Lab3 VCD/UART; preserve raw evidence, never invent MCU results."""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import statistics

CHANNELS = ["EVENT", "REACT", "IMU_TASK", "LONG_TASK", "LOOP", "UART_TX", "STRESS_EN", "UART_FLOOD"]

def read_vcd(path):
    signals, ids, values = {}, {}, {}
    scale, timestamp, in_header, in_scale = 1e-3, 0, True, False
    units = {"s":1e6,"ms":1e3,"us":1,"ns":1e-3,"ps":1e-6,"fs":1e-9}
    with Path(path).open(encoding="utf-8", errors="replace") as file:
        for raw in file:
            line = raw.strip()
            if in_header:
                if "$timescale" in line or in_scale:
                    m = re.search(r"(\d+)\s*(fs|ps|ns|us|ms|s)", line)
                    if m: scale = int(m[1]) * units[m[2]]
                    in_scale = "$end" not in line
                elif line.startswith("$var"):
                    fields = line.split()
                    name = fields[4]
                    if re.fullmatch(r"D[0-7]", name): name = CHANNELS[int(name[1])]
                    ids[fields[3]] = name
                    signals[name] = []
                elif line.startswith("$enddefinitions"): in_header = False
                continue
            if line.startswith("#"): timestamp = int(line[1:]) * scale
            elif line and line[0] in "01" and line[1:] in ids:
                name, state = ids[line[1:]], int(line[0])
                if values.get(name) != state:
                    signals[name].append((timestamp,state)); values[name] = state
    return signals, scale

def decode_uart(transitions, baud=115200):
    times=[v[0] for v in transitions]
    def at(t):
        n=bisect_right(times,t)-1
        return transitions[n][1] if n>=0 else 1
    bit=1e6/baud
    next_start, decoded = -1, []
    for start,state in transitions:
        if state or start<next_start: continue
        if at(start+0.5*bit): continue  # Reject a zero-width initial LOW.
        value=sum(at(start+(1.5+i)*bit)<<i for i in range(8))
        if at(start+9.5*bit):
            decoded.append((start,value)); next_start=start+9.6*bit
    return decoded

def parse_reports(text):
    reports, current = [], None
    for line in text.splitlines():
        # CLI serial logs may join the echoed command and the report header.
        # Preserve raw logs and locate the actual header inside that line.
        header_at = line.find("REPORT build=")
        if header_at >= 0:
            line = line[header_at:]
        if line.startswith("REPORT "):
            current={"header":line,"stats":{},"jitter":{},"hist":{},"lines":[line]}
            continue
        if current is None: continue
        current["lines"].append(line)
        keys=dict(re.findall(r"([A-Za-z_]+)=([^ ]+)",line))
        if line.startswith(("STAT ","JITTER ")):
            name=keys.pop("name")
            current["stats" if line.startswith("STAT ") else "jitter"][name]={k:int(v) for k,v in keys.items()}
        elif line.startswith("HIST "):
            parts=line.split(); current["hist"][parts[1].split("=")[1]] = [int(v) for v in parts[2:]]
        elif line.startswith(("LOAD ","MEM ","COUNTS ","STARTUP ")):
            current[line.split()[0].lower()]={k:int(v) for k,v in keys.items()}
        elif line.startswith("END_REPORT"):
            current.update(dict(re.findall(r"([A-Za-z_]+)=([^ ]+)",current["header"])))
            reports.append(current); current=None
    return reports

def summarize(values):
    return {"n":len(values),"min":min(values),"median":statistics.median(values),
            "avg":statistics.mean(values),"max":max(values)} if values else {"n":0}

def pair_saves(signals, console):
    pulses=[]; start=None
    for time,state in signals.get("LONG_TASK",[]):
        if state: start=time
        elif start is not None: pulses.append((start,time)); start=None
    logged=[]; scenario="unknown"
    for line in console.splitlines():
        if line.startswith("FIXTURE_SELFTEST_BEGIN"): scenario="DIAG"
        run=re.match(r"RUN scenario=(S[123])\b",line)
        if run: scenario=run[1]
        save=re.match(r"SAVE t_us=(\d+) duration_us=(\d+) status=(\S+) generation=(\d+)",line)
        if save: logged.append((scenario,int(save[1]),int(save[2]),save[3],int(save[4])))
    if len(pulses)!=len(logged): return []
    return [{"scenario":row[0],"software_start_us":row[1],"software_duration_us":row[2],
             "status":row[3],"generation":row[4],"gpio_start_us":pulse[0],
             "gpio_duration_us":pulse[1]-pulse[0],"difference_us":row[2]-(pulse[1]-pulse[0])}
            for row,pulse in zip(logged,pulses)]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--out",type=Path,default=Path("docs/metrics/wokwi"))
    args=parser.parse_args(); args.out.mkdir(parents=True,exist_ok=True)
    signals={}; resolution=None
    if args.input.suffix.lower()==".vcd":
        signals,resolution=read_vcd(args.input)
        if "UART_TX" not in signals: raise SystemExit("Missing UART_TX/D5. Use the Lab3 diagram.json.")
        console=bytes(b for _,b in decode_uart(signals["UART_TX"])).decode("ascii",errors="replace")
    else:
        console=args.input.read_text(encoding="utf-8",errors="replace")
    (args.out/"console.log").write_text(console,encoding="utf-8")
    reports=parse_reports(console)
    saves=pair_saves(signals,console)
    with (args.out/"save-comparison.csv").open("w",newline="",encoding="utf-8") as f:
        keys=["scenario","software_start_us","software_duration_us","status","generation",
              "gpio_start_us","gpio_duration_us","difference_us"]
        writer=csv.DictWriter(f,fieldnames=keys);writer.writeheader();writer.writerows(saves)
    reactions=[{k:int(v) for k,v in re.findall(r"(t_us|event_us|latency_us)=(\d+)",l)}
               for l in console.splitlines() if l.startswith("EVT ") and "latency_us=" in l]
    physical=[]
    # Pair each external rising edge with the first later software reaction edge.
    event_edges=[t for t,v in signals.get("EVENT",[]) if v==1]
    react_edges=[t for t,v in signals.get("REACT",[]) if v==1]
    for i,event in enumerate(event_edges):
        j=bisect_right(react_edges,event)
        if j<len(react_edges) and (i+1==len(event_edges) or react_edges[j]<event_edges[i+1]):
            physical.append({"event_vcd_us":event,"reaction_vcd_us":react_edges[j],"gpio_latency_us":react_edges[j]-event})
    comparison=[]
    if len(physical)==len(reactions):
        for a,b in zip(physical,reactions):
            comparison.append(dict(a,**b,delta_us=a["gpio_latency_us"]-b["latency_us"]))
    else:
        print(f"Event pairing incomplete: VCD={len(physical)} UART={len(reactions)}; no guessed matches.")
    with (args.out/"latency.csv").open("w",newline="",encoding="utf-8") as f:
        keys=["event_vcd_us","reaction_vcd_us","gpio_latency_us","event_us","t_us","latency_us","delta_us"]
        writer=csv.DictWriter(f,fieldnames=keys); writer.writeheader(); writer.writerows(comparison)
    with (args.out/"tasks.csv").open("w",newline="",encoding="utf-8") as f:
        writer=csv.writer(f); writer.writerow(["build","scenario","task","n","min_us","avg_us","max_us"])
        for r in reports:
            for name,s in r["stats"].items(): writer.writerow([r.get("build"),r.get("scenario"),name]+[s[k] for k in ("n","min_us","avg_us","max_us")])
    summary={"source":str(args.input),"resolution_us":resolution,"reports":reports,
             "gpio_latency_us":summarize([v["gpio_latency_us"] for v in physical]),
             "timestamp_latency_us":summarize([v["latency_us"] for v in reactions]),
             "two_methods_delta_us":summarize([v["delta_us"] for v in comparison]),
             "save_gpio_duration_us":summarize([v["gpio_duration_us"] for v in saves]),
             "save_software_minus_gpio_us":summarize([v["difference_us"] for v in saves]),
             "warning":"HOST_MODEL logs are algorithm tests, not Wokwi/MCU measurements" if any(x in console for x in ("HOST_MODEL","HOST_LOGIC","HOST_MOCK")) else None}
    (args.out/"summary.json").write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding="utf-8")
    lines=["# Аналіз фактичного запису", "",f"Джерело: `{args.input.name}`. Повних REPORT: {len(reports)}."]
    if summary["warning"]: lines += ["", "УВАГА: це HOST_MODEL з віртуальним часом. Ці числа не можна видавати за вимірювання STM32."]
    lines += ["", "| Сценарій | IMU запусків | IMU max мкс | Jitter max мкс | Пропуски | RX втрати |",
              "|---|---:|---:|---:|---:|---:|"]
    for r in reports:
        s=r["stats"].get("imu",{});j=r["jitter"].get("imu",{});c=r.get("counts",{})
        lines.append(f"| {r.get('scenario')} | {s.get('n','—')} | {s.get('max_us','—')} | {j.get('max_us','—')} | {j.get('missed','—')} | {c.get('rx_dropped','—')} |")
    lines += ["",f"Зовнішня подія → GPIO реакції: {summary['gpio_latency_us']}.",
              f"Різниця GPIO та MCU timestamps: {summary['two_methods_delta_us']}.","",
              f"Порівняно тривалість SAVE двома способами: {len(saves)} пар. Різниця MCU−GPIO: {summary['save_software_minus_gpio_us']}.","",
              "Перші автоматичні S1/S2/S3 є базовими прогонами. Додаткові stats після DONE належать новому S1.",
              "Перевірте build у кожному REPORT, кількість 35 реакцій S3, відсутність обрізання VCD та повноту END_REPORT."]
    (args.out/"results.md").write_text("\n".join(lines)+"\n",encoding="utf-8")
    print(f"Saved console, {len(reports)} reports, {len(comparison)} paired reactions to {args.out}")

if __name__=="__main__": main()
