"""Exact engineering figures for the report; no generated illustrations."""
import json
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
from fir_model import ROOT, coefficients


def main():
    out=ROOT/'docs/figures'
    out.mkdir(parents=True,exist_ok=True)
    q=np.asarray(coefficients())
    f=np.linspace(0,24000,16385)
    h=np.exp(-2j*np.pi*f[:,None]*np.arange(16)[None,:]/48000)@(q/32768)
    db=20*np.log10(np.maximum(abs(h),1e-8))
    crossing=float(np.interp(-3.0,db[:np.argmax(f>6000)][::-1],f[:np.argmax(f>6000)][::-1]))
    fig,ax=plt.subplots(figsize=(9,3.7),layout='constrained')
    ax.plot(f/1000,db,color='#007f82',lw=2)
    ax.axvline(6,color='#8192a6',ls='--',lw=1,label='Nominal design cutoff 6 kHz')
    ax.axhline(-3,color='#c3cbd3',lw=.8)
    ax.set(xlim=(0,24),ylim=(-100,3),xlabel='Frequency (kHz)',ylabel='Magnitude (dB)',
           title='Calculated response of the quantized 16-tap filter')
    ax.grid(alpha=.18); ax.legend(frameon=False)
    fig.savefig(out/'filter_response.png',dpi=180);plt.close(fig)
    (ROOT/'results/filter_response.json').write_text(json.dumps(
        dict(calculated_3db_frequency_hz=crossing,nominal_design_cutoff_hz=6000),indent=2)+'\n')

    fig,ax=plt.subplots(figsize=(10,4.6),layout='constrained')
    ax.set_xlim(0,10);ax.set_ylim(0,4.6);ax.axis('off')
    def box(x,y,w,h,title,details,color='#eef3f7'):
        ax.add_patch(FancyBboxPatch((x,y),w,h,boxstyle='round,pad=0.04',
                                  facecolor=color,edgecolor='#547089',lw=1.3))
        ax.text(x+w/2,y+h*.72,title,ha='center',va='center',fontsize=12,
                fontweight='bold',color='#162e48')
        ax.text(x+w/2,y+h*.36,details,ha='center',va='center',fontsize=10,color='#41546b')
    def arrow(start,end,label,dx=0,dy=0):
        ax.add_patch(FancyArrowPatch(start,end,arrowstyle='-|>',mutation_scale=14,
                                    lw=1.5,color='#007f82'))
        ax.text((start[0]+end[0])/2+dx,(start[1]+end[1])/2+dy,label,fontsize=9,
                ha='center',va='center',color='#41546b')
    box(.2,2.55,2.5,1.45,'ARM Cortex-A9','Stored input + C reference\nValidation + timing')
    box(3.65,2.55,2.4,1.45,'AXI4-Lite slave','Registers + status\nAW / W buffers')
    box(7.0,2.55,2.65,1.45,'FPGA FIR core','16-sample history\nOne reused multiplier','#e4f3f2')
    box(1.5,.35,3.1,1.25,'UART capture','Input, FPGA output, C output')
    box(6,.35,3.2,1.25,'Python / Matplotlib','Validate samples + plot')
    arrow((2.75,3.55),(3.6,3.55),'writes',dy=.22)
    arrow((3.6,2.95),(2.75,2.95),'reads',dy=-.22)
    arrow((6.1,3.55),(6.95,3.55),'input',dy=.22)
    arrow((6.95,2.95),(6.1,2.95),'result',dy=-.22)
    arrow((1.45,2.5),(2.6,1.65),'USB serial',dx=-.5)
    arrow((4.65,.95),(5.95,.95),'CSV',dy=.2)
    ax.text(5,4.4,'Hardware / software co-design',ha='center',fontsize=16,
            fontweight='bold',color='#162e48')
    fig.savefig(out/'architecture.png',dpi=180);plt.close(fig)
    print(f'Figures generated; calculated -3 dB frequency = {crossing:.1f} Hz')


if __name__=='__main__':main()
