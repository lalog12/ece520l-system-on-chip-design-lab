"""Independent arithmetic, simulation-log, and capture-validation checks."""
import csv
import json
from pathlib import Path
import sys
import tempfile
import unittest
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'python'))
from fir_model import coefficients, filter_samples, round_saturate
from plot_results import read_capture, analyze


class ProjectTests(unittest.TestCase):
    def test_rounding_boundaries(self):
        for acc, value in [(0,0),(16383,0),(16384,1),(49152,2),
                           (-16383,0),(-16384,-1),(-49152,-2),
                           (32767*32768,32767),(32768*32768,32767),
                           (-32768*32768,-32768),(-40000*32768,-32768)]:
            self.assertEqual(round_saturate(acc),value)

    def test_coefficient_contract(self):
        q=coefficients()
        self.assertEqual(len(q),16)
        self.assertEqual(q,q[::-1])
        self.assertEqual(sum(q),32768)
        # Independently reproduce a normalized Hamming-windowed sinc.
        m=np.arange(16)-7.5
        h=.25*np.sinc(.25*m)*np.hamming(16)
        h/=h.sum()
        self.assertLess(np.max(np.abs(np.array(q)/32768-h)),1.5/32768)

    def test_independent_convolution(self):
        rng=np.random.default_rng(16384)
        x=rng.integers(-32768,32768,12000,dtype=np.int64)
        acc=np.convolve(x,np.array(coefficients(),dtype=np.int64))[:len(x)]
        expected=np.sign(acc)*((np.abs(acc)+16384)//32768)
        expected=np.clip(expected,-32768,32767)
        self.assertTrue(np.array_equal(filter_samples(x),expected))
        signs=np.where(np.array(coefficients())[::-1]>=0,32767,-32768)
        self.assertEqual(filter_samples(signs)[-1],32767)
        inverted=np.where(signs>0,-32768,32767)
        self.assertEqual(filter_samples(inverted)[-1],-32768)

    def test_all_simulation_logs(self):
        for name in ['core_samples.csv','axi_samples.csv']:
            with (ROOT/'results'/name).open() as f: rows=list(csv.DictReader(f))
            self.assertEqual(len(rows),6353)
            self.assertTrue(all(r['output_rtl']==r['output_reference'] for r in rows))
        self.assertEqual((ROOT/'results/core_samples.csv').read_text(),
                         (ROOT/'results/axi_samples.csv').read_text())

    def test_rtl_capture(self):
        metadata,a=read_capture(ROOT/'results/rtl_capture.csv')
        metrics,_=analyze(metadata,a)
        self.assertEqual(metadata['source'],'rtl_simulation')
        self.assertEqual(metrics['output_mismatches'],0)
        self.assertEqual(metrics['samples'],1536)
        self.assertGreater(metrics['tone_gain_db']['1000'],-.1)
        self.assertLess(metrics['tone_gain_db']['12000'],-50)
        self.assertNotIn('end_to_end_speedup',metrics)

    def test_capture_rejects_corruption(self):
        text=(ROOT/'results/rtl_capture.csv').read_text()
        mutations=[text.replace('# end_capture=1',''),
                   text.replace('# sample_count=1536','# sample_count=1'),
                   text.replace('# source=rtl_simulation','# source=software'),
                   text.replace('1,10566','0,10566'),
                   text.replace('# sample_rate_hz=48000','# sample_rate_hz=0'),
                   text.replace('sample_index,input','sample_index,unrecognized')]
        # Change an actual data index without assuming the sample's amplitude.
        lines=text.splitlines(); header=lines.index('sample_index,input,output_rtl,output_reference')
        fields=lines[header+2].split(','); fields[0]='0'; lines[header+2]=','.join(fields)
        mutations[3]='\n'.join(lines)
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'bad.csv'
            for value in mutations:
                p.write_text(value)
                with self.assertRaises(ValueError): read_capture(p)

    def test_mismatch_is_detected(self):
        metadata,a=read_capture(ROOT/'results/rtl_capture.csv')
        a[20,2]+=1
        metrics,_=analyze(metadata,a)
        self.assertEqual(metrics['output_mismatches'],1)
        self.assertEqual(metrics['max_absolute_error_lsb'],1)

    def test_model_range(self):
        for value in [-32769,32768]:
            with self.assertRaises(ValueError): filter_samples([value])


if __name__=='__main__': unittest.main(verbosity=2)
