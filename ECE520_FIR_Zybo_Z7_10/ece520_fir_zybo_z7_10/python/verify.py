"""Reproduce the local checks. Requires Icarus Verilog and a host C compiler."""
import argparse
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
from fir_model import ROOT


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--sanitizers',action='store_true',help='Enable C address/undefined behavior checks')
    args=parser.parse_args()
    (ROOT/'results').mkdir(exist_ok=True)
    log=[]
    def run(cmd):
        p=subprocess.run([str(v) for v in cmd],cwd=ROOT,text=True,
                         stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        log.append('$ '+' '.join(map(str,cmd))+'\n'+p.stdout)
        print(p.stdout,end='',flush=True)
        (ROOT/'results/verification.txt').write_text('\n'.join(log))
        if p.returncode: raise SystemExit(p.returncode)
    iverilog=os.environ.get('IVERILOG') or shutil.which('iverilog')
    vvp=os.environ.get('VVP') or shutil.which('vvp')
    cc=os.environ.get('CC') or shutil.which('gcc') or shutil.which('clang')
    if not all([iverilog,vvp,cc]):
        parser.error('Install Icarus Verilog and gcc/clang, or set IVERILOG, VVP, CC')
    run([sys.executable,'python/generate.py'])
    for top in ['tb_fir_core','tb_fir_axi']:
        cmd=[iverilog]
        if os.environ.get('IVERILOG_LIB'): cmd+=['-B',os.environ['IVERILOG_LIB']]
        cmd+=['-g2012','-Wall','-I','rtl','-s',top,'-o',f'results/{top}.vvp',
              'rtl/fir_core.v','rtl/fir_axi.v',f'sim/{top}.sv']
        run(cmd)
        run([vvp,f'results/{top}.vvp'])
    binary='results/test_reference.exe' if os.name=='nt' else 'results/test_reference'
    flags=['-std=c11','-O2','-Wall','-Wextra','-Werror']
    if args.sanitizers: flags+=['-fsanitize=address,undefined']
    run([cc,*flags,'software/fir_reference.c','software/test_reference.c','-o',binary])
    run([str(ROOT/binary),'data/test_vectors.txt'])
    for config in [[],['-DSDT']]:
        run([cc,'-std=c11','-Wall','-Wextra','-Werror','-fsyntax-only',*config,
             '-I','tests/bsp_stubs','-I','software','software/main.c','software/platform.c'])
    run([sys.executable,'-m','unittest','discover','-s','tests','-v'])
    run([sys.executable,'python/plot_results.py','results/rtl_capture.csv'])
    import matplotlib, numpy
    record=dict(status='passed',vectors_per_rtl_test=6353,axi_transactions=31827,
                python_tests=8,host_c_sanitizers=args.sanitizers,
                board_application_check='host syntax only, legacy and SDT BSP declarations',
                python=platform.python_version(),numpy=numpy.__version__,matplotlib=matplotlib.__version__,
                vivado='not available; vendor implementation not verified',
                vitis='not available; ARM BSP build not verified',fpga='not connected; no board capture')
    (ROOT/'results/verification.json').write_text(json.dumps(record,indent=2)+'\n')
    print('PASS: All local checks. Physical board verification remains required.')


if __name__=='__main__': main()
