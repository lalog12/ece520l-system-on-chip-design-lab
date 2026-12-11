"""Plot captured samples without substituting a software-generated output."""
import argparse
import csv
import io
import json
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from fir_model import ROOT, filter_samples


def read_capture(path):
    lines = Path(path).read_text(encoding='utf-8-sig').splitlines()
    starts = [i for i, line in enumerate(lines) if line.strip().startswith('# source=')]
    if len(starts) != 1:
        raise ValueError('Capture must contain exactly one # source= block')
    metadata, data_lines, finished = {}, [], False
    for line in lines[starts[0]:]:
        line = line.strip()
        if not line:
            continue
        if line.startswith('#'):
            if '=' in line:
                key, val = line[1:].strip().split('=', 1)
                if key in metadata:
                    raise ValueError(f'Duplicate metadata: {key}')
                metadata[key] = val
                if key == 'end_capture':
                    if val != '1':
                        raise ValueError('Invalid capture terminator')
                    finished = True
                    break
        else:
            data_lines.append(line)
    if not finished:
        raise ValueError('Incomplete capture: # end_capture=1 is missing')
    source = metadata.get('source')
    if source == 'fpga':
        output_key, reference_key = 'output_fpga', 'output_c'
        if metadata.get('filter_id') != '0x46495210':
            raise ValueError('Capture does not identify this FIR implementation')
    elif source == 'rtl_simulation':
        output_key, reference_key = 'output_rtl', 'output_reference'
    else:
        raise ValueError('Source must be fpga or rtl_simulation')
    reader = csv.DictReader(io.StringIO('\n'.join(data_lines)))
    fields = ['sample_index', 'input', output_key, reference_key]
    if reader.fieldnames != fields:
        raise ValueError(f'Expected CSV header: {",".join(fields)}')
    rows = []
    for row in reader:
        if None in row or any(row.get(k) is None for k in fields):
            raise ValueError('Malformed CSV row')
        rows.append([int(row[k]) for k in fields])
    if len(rows) < 64:
        raise ValueError('At least 64 samples are required for this analysis')
    a = np.asarray(rows, dtype=np.int64)
    if not np.array_equal(a[:,0], np.arange(len(a))):
        raise ValueError('Sample indices must be contiguous, starting at zero')
    if np.any(a[:,1:] < -32768) or np.any(a[:,1:] > 32767):
        raise ValueError('Captured data are outside signed 16-bit range')
    if int(metadata.get('sample_count', '-1')) != len(a):
        raise ValueError('Recorded sample count does not match the CSV')
    fs = float(metadata.get('sample_rate_hz', 'nan'))
    if not np.isfinite(fs) or fs != 48000:
        raise ValueError('This fixed coefficient design requires nominal fs=48000 Hz')
    if source == 'fpga':
        if int(metadata.get('mac_cycles', '-1')) != 16*len(a):
            raise ValueError('MAC cycle counter does not match sample count')
        if metadata.get('mismatch_count') != '0':
            raise ValueError('Board reported a failed validation')
    return metadata, a


def tone_amplitudes(samples, fs):
    # Joint least-squares tone fit after the 15-sample FIR startup transient.
    n = np.arange(32, len(samples))
    matrix = np.column_stack([np.sin(2*np.pi*f*n/fs) for f in [1000,12000]] +
                             [np.cos(2*np.pi*f*n/fs) for f in [1000,12000]] +
                             [np.ones(len(n))])
    b = np.linalg.lstsq(matrix, np.asarray(samples)[32:]/32768.0, rcond=None)[0]
    return np.hypot(b[:2], b[2:4])


def analyze(metadata, a):
    fs = float(metadata['sample_rate_hz'])
    expected = np.asarray(filter_samples(a[:,1]), dtype=np.int64)
    errors = a[:,2] - expected
    captured_reference_errors = a[:,3] - expected
    metrics = dict(source=metadata['source'], samples=len(a), sample_rate_hz=fs,
                   output_mismatches=int(np.count_nonzero(errors)),
                   captured_reference_mismatches=int(np.count_nonzero(captured_reference_errors)),
                   max_absolute_error_lsb=int(np.max(np.abs(errors))),
                   rms_error_lsb=float(np.sqrt(np.mean(errors.astype(float)**2))),
                   filter_group_delay_samples=7.5, filter_group_delay_us=7.5/fs*1e6,
                   sample_alignment='causal, no delay compensation',
                   timing_axis='nominal signal time; not measured board throughput')
    if metadata['source'] == 'fpga':
        freq = int(metadata['timer_frequency_hz'])
        repetitions = int(metadata['repetitions'])
        sw, hw = int(metadata['software_total_ticks']), int(metadata['hardware_total_ticks'])
        if min(freq, repetitions, sw, hw) <= 0:
            raise ValueError('Timing metadata must be positive')
        metrics.update(software_us_per_sample=sw/freq/repetitions/len(a)*1e6,
                       hardware_with_transfer_us_per_sample=hw/freq/repetitions/len(a)*1e6,
                       end_to_end_speedup=sw/hw)
    # The named amplitudes describe this project's known two-tone stimulus only.
    prescribed = np.rint(12000*np.sin(2*np.pi*1000*a[:,0]/fs) +
                         9000*np.sin(2*np.pi*12000*a[:,0]/fs)).astype(np.int64)
    if np.array_equal(a[:,1], prescribed):
        inp, out = tone_amplitudes(a[:,1],fs), tone_amplitudes(a[:,2],fs)
        metrics['tone_gain_db'] = {str(f):float(20*np.log10(max(b,1e-15)/c))
                                  for f,b,c in zip([1000,12000],out,inp)}
    return metrics, expected


def plot_capture(path, outdir):
    metadata, a = read_capture(path)
    metrics, expected = analyze(metadata, a)
    outdir = Path(outdir)
    outdir.mkdir(parents=True, exist_ok=True)
    hardware = metadata['source'] == 'fpga'
    prefix = 'fpga' if hardware else 'rtl_simulation'
    title = 'Original samples vs. FPGA filtered output' if hardware else 'Original samples vs. RTL simulated output'
    label = 'FPGA output' if hardware else 'RTL simulation output'
    fs = float(metadata['sample_rate_hz'])
    t = a[:,0]/fs*1000
    x,y = a[:,1]/32768.,a[:,2]/32768.
    plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,
                         'axes.spines.top':False,'axes.spines.right':False,
                         'axes.titleweight':'bold','savefig.facecolor':'white'})
    fig, axes = plt.subplots(3,1,figsize=(11,10),layout='constrained',
                             gridspec_kw={'height_ratios':[1.2,1,0.65]})
    fig.suptitle(title,fontsize=17,fontweight='bold',color='#162e48')
    ax = axes[0]
    shown = min(len(a),384)
    ax.plot(t[:shown],x[:shown],'.-',ms=2,lw=.85,color='#8095ae',label='Original samples')
    ax.plot(t[:shown],y[:shown],'.-',ms=2,lw=1.6,color='#007f82',label=label)
    ax.set(xlabel='Nominal signal time (ms)',ylabel='Amplitude (sample / 32768)',
           title=f'Causal sample comparison | first {shown} of {len(a):,} samples')
    ax.legend(loc='upper right',frameon=False,ncol=2)
    ax.text(.012,.02,'No time shift applied | FIR group delay: 7.5 samples (156.25 us)',
            transform=ax.transAxes,fontsize=9,color='#41546b')
    ax.grid(alpha=.17)
    ax=axes[1]
    window=np.hanning(len(a)-32)
    freq=np.fft.rfftfreq(len(window),1/fs)
    for signal,color,name in [(x,'#8095ae','Original'),(y,'#007f82',label)]:
        spectrum=np.abs(np.fft.rfft(signal[32:]*window))/window.sum()
        spectrum[1:-1 if len(window)%2==0 else None]*=2
        ax.plot(freq/1000,20*np.log10(np.maximum(spectrum,1e-6)),color=color,lw=1.2,label=name)
    ax.set(xlabel='Frequency (kHz)',ylabel='Amplitude (dBFS)',xlim=(0,fs/2000),ylim=(-100,0),
           title='Frequency content | Hann window, first 32 samples excluded')
    ax.grid(alpha=.17)
    ax.legend(frameon=False,loc='upper right')
    axes[2].plot(a[:,0],a[:,2]-expected,color='#bb5037',lw=1)
    axes[2].set(xlabel='Sample index',ylabel='Error (LSB)',
                title=f'Output minus integer reference | {metrics["output_mismatches"]} mismatches',
                ylim=(-1,1) if metrics['max_absolute_error_lsb']==0 else (None,None))
    axes[2].grid(alpha=.17)
    tag='MEASURED FPGA CAPTURE' if hardware else 'RTL SIMULATION - NO PHYSICAL FPGA MEASUREMENT'
    fig.supxlabel(f'{tag} | 16 taps | Q1.15 | nominal fs = 48 kHz',fontsize=9,color='#41546b')
    for ext in ['png','pdf']:
        fig.savefig(outdir/f'{prefix}_comparison.{ext}',dpi=200)
    plt.close(fig)
    (outdir/f'{prefix}_metrics.json').write_text(json.dumps(metrics,indent=2)+'\n')
    print(json.dumps(metrics,indent=2))
    return metrics


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('capture',type=Path)
    p.add_argument('--outdir',type=Path,default=ROOT/'results')
    args=p.parse_args()
    try:
        m=plot_capture(args.capture,args.outdir)
    except (ValueError,KeyError,OSError) as e:
        p.exit(1,f'Capture error: {e}\n')
    if m['output_mismatches'] or m['captured_reference_mismatches']:
        p.exit(2,'Validation failed. Inspect the error plot.\n')


if __name__=='__main__': main()
