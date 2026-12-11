"""Known edges and serial bytes verify the independent trace decoder."""
import importlib.util
from pathlib import Path
import tempfile
import unittest

path=Path(__file__).resolve().parent.parent/"tools/analyze_metrics.py"
spec=importlib.util.spec_from_file_location("analysis",path)
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)

class AnalysisTest(unittest.TestCase):
    def test_uart_idle_glitch(self):
        self.assertEqual(m.decode_uart([(0,0),(0,1)]),[])
    def test_uart(self):
        bit=1e6/115200; edges=[(0,1)]; time=100
        for byte in b"BOOT lab=3\r\n":
            for i,state in enumerate([0]+[(byte>>i)&1 for i in range(8)]+[1]):
                if edges[-1][1]!=state: edges.append((time+i*bit,state))
            time+=10*bit
        self.assertEqual(bytes(b for _,b in m.decode_uart(edges)),b"BOOT lab=3\r\n")
    def test_vcd(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"test.vcd"
            p.write_text("$timescale 1 ns $end\n$var wire 1 ! D0 $end\n$enddefinitions $end\n#0\n0!\n#1000\n1!\n#2000\n0!\n")
            signals,resolution=m.read_vcd(p)
            self.assertEqual(signals["EVENT"],[(0,0),(1,1),(2,0)])
            self.assertEqual(resolution,0.001)
    def test_report(self):
        s="REPORT build=src-a scenario=S3 window_us=60000000 imu_period_us=20000\nSTAT name=imu n=100 min_us=1 avg_us=2 max_us=3\nJITTER name=imu n=99 min_us=-3 max_us=5 avg_abs_us=2 missed=0\nEND_REPORT\n"
        r=m.parse_reports(s)[0]
        self.assertEqual(r["stats"]["imu"]["max_us"],3)
        self.assertEqual(r["jitter"]["imu"]["min_us"],-3)
        self.assertEqual(r["scenario"],"S3")
    def test_save_pairing(self):
        sig={"LONG_TASK":[(0,0),(100,1),(1060,0),(2000,1),(3950,0)]}
        log="RUN scenario=S3 seconds=60\nSAVE t_us=90 duration_us=1000 status=OK generation=6\nSAVE t_us=1990 duration_us=2000 status=OK generation=7\n"
        rows=m.pair_saves(sig,log)
        self.assertEqual([r["difference_us"] for r in rows],[40,50])
        self.assertEqual(rows[0]["scenario"],"S3")
        sig["LONG_TASK"].pop()
        self.assertEqual(m.pair_saves(sig,log),[])
    def test_diagnostic_save(self):
        sig={"LONG_TASK":[(0,0),(10,1),(50,0),(100,1),(200,0)]}
        log="RUN scenario=S1 seconds=60\nFIXTURE_SELFTEST_BEGIN\nSAVE t_us=1 duration_us=60 status=OK generation=1\nFIXTURE_SELFTEST result=PASS\nRUN scenario=S2 seconds=60\nSAVE t_us=90 duration_us=120 status=OK generation=2\n"
        self.assertEqual([r['scenario'] for r in m.pair_saves(sig,log)],['DIAG','S2'])
if __name__=="__main__": unittest.main()
