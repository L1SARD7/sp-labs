import unittest,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'tools'))
from analyze_lr5 import final_report,extract

def report(window):
 return f'''REPORT build=src-0123456789ab scenario=S3 window_us={window} imu_period_us=20000
STAT name=probe_latency n=0 min_us=0 avg_us=0 max_us=0
JITTER name=imu n=2 min_us=-12 max_us=8 avg_abs_us=8 missed=0
COUNTS commands=2 rx_dropped=0 rx_ore=0 saves=35
END_REPORT
'''
class Reports(unittest.TestCase):
 def test_choose_full(self):self.assertEqual(int(final_report(report(46000000)+report(60000100),'S3')['window_us']),60000100)
 def test_partial_fails(self):
  with self.assertRaises(ValueError):final_report(report(46000000),'S3')
 def test_host_fails(self):
  with self.assertRaises(ValueError):final_report('HOST_LOGIC\n'+report(60000000),'S3')
 def test_empty_not_zero(self):self.assertIsNone(extract(final_report(report(60000000),'S3'))['probe_max_us'])
 def test_both_jitter_tails(self):self.assertEqual(extract(final_report(report(60000000),'S3'))['imu_abs_jitter_max_us'],12)
if __name__=='__main__':unittest.main()
