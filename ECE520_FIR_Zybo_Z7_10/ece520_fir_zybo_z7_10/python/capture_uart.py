"""Record one board run, validate it, then atomically save the CSV."""
import argparse
from pathlib import Path
import time
import serial
from fir_model import ROOT
from plot_results import read_capture, analyze


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--port',required=True,help='COM5 on Windows, /dev/ttyUSB1 on Linux')
    p.add_argument('--baud',type=int,default=115200)
    p.add_argument('--timeout',type=float,default=120)
    p.add_argument('--output',type=Path,default=ROOT/'results/fpga_capture.csv')
    args=p.parse_args()
    if args.output.exists():
        p.error('Output exists. Choose a new --output to preserve the previous capture.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    temporary=args.output.with_suffix('.partial')
    if temporary.exists(): p.error(f'Previous partial capture exists: {temporary}')
    print('Listening. Run the application in Vitis now.',flush=True)
    lines=[]
    deadline=time.monotonic()+args.timeout
    try:
        with serial.Serial(args.port,args.baud,timeout=1) as port:
            while time.monotonic()<deadline:
                raw=port.readline()
                if not raw: continue
                line=raw.decode('ascii',errors='strict').strip()
                if line.startswith('ERROR:'): raise ValueError(line)
                if line=='# source=fpga':
                    if lines: raise ValueError('A second run started before the first completed')
                    lines=[line]
                elif lines:
                    lines.append(line)
                    if line=='# end_capture=1': break
            else: raise ValueError('Capture timed out. Run the board application after listening begins.')
        temporary.write_text('\n'.join(lines)+'\n',encoding='ascii')
        metadata,data=read_capture(temporary)
        metrics,_=analyze(metadata,data)
        if metrics['output_mismatches'] or metrics['captured_reference_mismatches']:
            raise ValueError('Captured output failed exact reference comparison')
        temporary.rename(args.output)
        print(f'Saved {len(data)} validated FPGA samples to {args.output}')
    except (OSError,ValueError,serial.SerialException) as e:
        if lines and not temporary.exists(): temporary.write_text('\n'.join(lines)+'\n')
        p.exit(1,f'Capture failed: {e}\n')


if __name__=='__main__': main()
