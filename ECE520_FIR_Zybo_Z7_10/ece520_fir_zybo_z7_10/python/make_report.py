"""Build the evidence-based PDF report from the verified local results."""
import json
from pathlib import Path
import subprocess
import sys
from xml.sax.saxutils import escape
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import letter
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import inch
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image, PageBreak
from fir_model import ROOT

NAVY=colors.HexColor('#162e48')
TEAL=colors.HexColor('#007f82')
LIGHT=colors.HexColor('#eef3f7')
GRAY=colors.HexColor('#41546b')


def main():
    subprocess.run([sys.executable,str(ROOT/'python/make_figures.py')],check=True)
    metrics=json.loads((ROOT/'results/rtl_simulation_metrics.json').read_text())
    verified=json.loads((ROOT/'results/verification.json').read_text())
    resources=json.loads((ROOT/'results/yosys_summary.json').read_text())
    if verified['status']!='passed' or metrics['output_mismatches']:
        raise ValueError('Report requires a passing local verification run')
    styles=getSampleStyleSheet()
    styles.add(ParagraphStyle(name='ProjectTitle',fontName='Helvetica-Bold',fontSize=27,
                              leading=31,textColor=NAVY,spaceAfter=16))
    styles.add(ParagraphStyle(name='Section',fontName='Helvetica-Bold',fontSize=16,
                              leading=20,textColor=NAVY,spaceAfter=12))
    styles.add(ParagraphStyle(name='Body',fontName='Helvetica',fontSize=10.2,
                              leading=15,spaceAfter=9,textColor=GRAY))
    styles.add(ParagraphStyle(name='SmallText',fontName='Helvetica',fontSize=8.4,
                              leading=11,spaceAfter=7,textColor=GRAY))
    styles.add(ParagraphStyle(name='CodeText',fontName='Courier',fontSize=8.5,
                              leading=12,spaceAfter=9,textColor=NAVY,backColor=LIGHT,
                              borderPadding=7))
    styles.add(ParagraphStyle(name='Cell',fontName='Helvetica',fontSize=9,
                              leading=12,textColor=GRAY))
    story=[]
    def p(text,style='Body'): story.append(Paragraph(text,styles[style]))
    def heading(text): p(text,'Section')
    def table(rows,widths):
        data=[[Paragraph(escape(str(c)),styles['Cell']) for c in row] for row in rows]
        t=Table(data,colWidths=widths,repeatRows=1,hAlign='LEFT')
        t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),LIGHT),
                              ('VALIGN',(0,0),(-1,-1),'TOP'),
                              ('LINEBELOW',(0,0),(-1,0),1,TEAL),
                              ('LINEBELOW',(0,1),(-1,-1),.35,colors.HexColor('#dce4eb')),
                              ('LEFTPADDING',(0,0),(-1,-1),8),('RIGHTPADDING',(0,0),(-1,-1),8),
                              ('TOPPADDING',(0,0),(-1,-1),6),('BOTTOMPADDING',(0,0),(-1,-1),6)]))
        story.append(t);story.append(Spacer(1,12))
    def page(): story.append(PageBreak())
    def fig(path,width):
        from PIL import Image as PILImage
        w,h=PILImage.open(path).size
        story.append(Image(str(path),width=width,height=width*h/w))
        story.append(Spacer(1,8))

    p('ECE 520/L  |  SYSTEM-ON-CHIP DESIGN','SmallText')
    p('A 16-tap FIR filter<br/>for the Zybo Z7-10','ProjectTitle')
    p('Implementation and verification report<br/>Eduardo Gallegos | December 7, 2026')
    p('<b>Verification status:</b> RTL simulation, host C verification, independent Python checks, and '
      'open-source synthesis have passed. A physical FPGA capture, vendor implementation, measured '
      'performance, and demonstration recording are still required. This report makes no claim of a completed board run.')
    heading('Project objective')
    p('Implement the proposed processor/FPGA co-design: ARM software supplies stored samples, a custom '
      'Verilog FIR filters them through AXI4-Lite, and the processor retrieves output for correctness and '
      'performance analysis. The professor requested a Matplotlib comparison of original samples and FPGA output. '
      'The delivered capture/plot workflow supports that comparison; the current figure uses actual RTL simulator output.')
    fig(ROOT/'docs/figures/architecture.png',6.9*inch)
    table([['Component','Responsibility'],
           ['ARM Cortex-A9','Input generation/storage, C reference, MMIO control, validation, timing, UART export'],
           ['Programmable logic','Sample history, 16 multiply-accumulate steps, rounding, saturation, result holding'],
           ['Python','Capture checks, independent reference, comparison/spectrum/error plots']],
          [1.5*inch,5.4*inch])
    p('Scope follows the supplied proposal and course guidelines. No external ADC, audio codec, enclosure, or streaming DMA is required by the proposal.','SmallText')
    page()

    heading('1. Filter and numerical specification')
    table([['Property','Implementation'],['Device','xc7z010clg400-1, Zybo Z7-10'],
           ['Nominal signal rate / design cutoff','48,000 samples/s / 6,000 Hz'],
           ['Filter','16 taps, Hamming-windowed sinc, symmetric coefficients'],
           ['Input / coefficient / output','Signed 16-bit Q1.15'],
           ['Arithmetic','Signed 32-bit products, 40-bit accumulation'],
           ['Quantization','Nearest rounding, ties away from zero, then saturation'],
           ['Group delay','(16 - 1)/2 = 7.5 samples = 156.25 us at nominal 48 kHz'],
           ['Target PL clock / arithmetic duration','100 MHz / 16 MAC cycles after sample acceptance']],
          [2.5*inch,4.4*inch])
    p('The mathematical operation uses zero initial history:')
    p('acc[n] = sum(k=0..15, coefficient_q15[k] * input[n-k])<br/>'
      'output[n] = saturate16(sign(acc) * floor((abs(acc) + 16384) / 32768))','CodeText')
    p('The integer coefficients are generated together for Verilog and C. Their sum is 32,768, so the '
      'DC gain is exactly one before output quantization. Symmetry is preserved by applying the small '
      'normalization correction equally to the center pair.')
    p('-42, -177, -406, -352, 669, 2961, 5846, 7885,<br/>'
      '7885, 5846, 2961, 669, -352, -406, -177, -42','CodeText')
    p('A 40-bit accumulator exceeds the 36-bit conservative width needed for 16 signed 16 x 16 products. '
      'Rounding uses positive magnitudes to avoid signed-shift ambiguities in the C reference. '
      'Overflow at the output saturates to -32,768 or 32,767 instead of wrapping.')
    fig(ROOT/'docs/figures/filter_response.png',6.1*inch)
    p('Calculated frequency response from the quantized coefficients. The 6 kHz value is the windowed-sinc design cutoff; '
      'it is not the -3 dB point or a sharp passband edge. The calculated -3 dB point is approximately 4.706 kHz.','SmallText')
    page()

    heading('2. Hardware and AXI behavior')
    p('The core shifts one accepted input into its 16-sample history, then reuses one multiplier for 16 MAC clocks. '
      'It holds the output and valid flag until acknowledged. No new sample is accepted while a MAC or unconsumed '
      'output occupies the core. Reset clears history and aborts an in-flight operation.')
    p('The wrapper buffers AXI write address and data independently. It holds B and R responses stable while '
      'the master applies backpressure. The 32-bit address ports decode the full physical addresses, with base '
      '0x43C00000 matching both the processor application and the Vivado address assignment.')
    table([['Offset','Register','Access / meaning'],
           ['0x00','CONTROL','Write bit 0 of byte 0 to clear state/counters; reads zero'],
           ['0x04','STATUS','Read: busy bit 0, valid bit 1, ready bit 2'],
           ['0x08','INPUT_DATA','Write signed bits 15:0 when ready; both low strobes required'],
           ['0x0C','OUTPUT_DATA','Read sign-extended output; consumes exactly one result'],
           ['0x10','SAMPLE_COUNT','Read accepted sample count since clear'],
           ['0x14','MAC_CYCLES','Read MAC busy clocks since clear'],
           ['0x18','ID','Read 0x46495210']],
          [.7*inch,1.5*inch,4.7*inch])
    p('Invalid or misaligned accesses return SLVERR. Writing input while occupied does not alter history. '
      'An empty result read returns SLVERR; an input write with no asserted strobes is a no-op. '
      'Software performs serialized transactions and polls status with a bounded timeout.')
    heading('3. Verification evidence')
    table([['Check','Observed result'],
           ['Core simulation','6,353 vectors, zero mismatches; exact 16-cycle MAC duration'],
           ['AXI simulation','6,353 vectors, zero mismatches; 31,827 checked transactions'],
           ['Host C reference','6,353 vectors, exact match; address/undefined-behavior sanitizer run'],
           ['Python verification','8 tests passed, including independent 12,000-sample convolution'],
           ['Board application C','Host syntax checks for legacy/SDT APIs; actual BSP link pending'],
           ['Open-source synthesis','Yosys check passes; 7-series technology mapping completed']],
          [1.7*inch,5.2*inch])
    p('Input cases: zeros, impulse, positive/negative step, alternating extremes, ramp, constructed saturation, '
      'seeded random data, and a two-tone signal. Protocol checks cover AW-first/W-first/simultaneous writes, '
      'B/R stalls, rejected accesses, clear/reset, output consumption, counters, and stalled output stability. '
      'Capture tests reject incomplete files, duplicate indices, unsupported sources, and invalid metadata.','SmallText')
    p('LeakSanitizer was disabled because the execution host does not support it; the reference allocates no dynamic memory. '
      'AddressSanitizer and UndefinedBehaviorSanitizer were enabled. Full logs and versions are supplied.','SmallText')
    page()

    heading('4. Original samples versus filtered output')
    p('The input is round(12,000 sin(2 pi 1,000 n/48,000) + 9,000 sin(2 pi 12,000 n/48,000)). '
      'There are 1,536 samples. The output below was recorded directly by the Verilog core testbench and '
      'independently reproduced through the AXI wrapper. It is <b>RTL simulation, not a physical FPGA measurement</b>.')
    fig(ROOT/'results/rtl_simulation_comparison.png',6.9*inch)
    table([['Metric','Observed simulation result'],['Integer mismatches / maximum error','0 / 0 LSB'],
           ['1 kHz gain',f'{metrics["tone_gain_db"]["1000"]:.3f} dB'],
           ['12 kHz gain',f'{metrics["tone_gain_db"]["12000"]:.3f} dB']],
          [3*inch,3.9*inch])
    p('No delay compensation is applied. The spectrum excludes the first 32 samples and uses a Hann window. '
      'Tone gains use a joint least-squares sine/cosine fit. The time axis is nominal signal time; it does not measure board throughput.','SmallText')
    page()

    heading('5. Resource mapping and performance method')
    p('Open-source Yosys synthesis mapped the custom AXI peripheral and FIR core to Xilinx 7-series primitives. '
      'This establishes structural synthesizability in Yosys, while Vivado synthesis, placement, routing, '
      'constraints, and bitstream generation still require the vendor installation.')
    table([['Mapped primitive','Yosys count'],
           ['DSP48E1 multiplier',resources['counts']['DSP48E1']],
           ['FDRE registers',resources['counts']['FDRE']],
           ['LUT2-LUT6 total',resources['lut_total']],
           ['CARRY4',resources['counts']['CARRY4']]],
          [4.9*inch,2*inch])
    p('Counts exclude the processor, AXI interconnect, reset IP, and physical implementation. The register-based '
      '16-sample history is intentional; Yosys reports converting the small history array to registers. '
      'The 100 MHz clock is a target, not a verified routed result.')
    heading('Board benchmark procedure')
    p('The processor application validates a warm-up batch, then times 16 complete batches for software and '
      'hardware. Both paths clear their filter state for each batch. The hardware interval includes reset, '
      'sample register writes, ready/valid polling, and output reads. UART output and checksum consumption '
      'occur outside the measured intervals. The final exported FPGA output is checked again after timing.')
    p('us/sample = total_ticks * 1e6 / (timer_frequency_hz * repetitions * samples)<br/>'
      'end-to-end speedup = software_total_ticks / hardware_total_ticks','CodeText')
    p('The BSP provides the timer frequency through COUNTS_PER_SECOND. It must not be replaced with the PL '
      'clock rate. CPU and PL frequencies, compiler optimization, cache state, and tool release must accompany '
      'the measured results. A slowdown is plausible with per-sample MMIO and is a valid experimental finding.')
    table([['Physical result','Current status'],['Vivado LUT / FF / DSP / BRAM counts','Not measured'],
           ['Routed setup / hold / unconstrained paths','Not measured'],
           ['Software execution time','Not measured on ARM'],
           ['Hardware execution time including transfers','Not measured on board'],
           ['End-to-end speedup','Not measured'],['FPGA sample comparison','Capture workflow supplied; board capture pending']],
          [3.7*inch,3.2*inch])
    p('The 16 arithmetic cycles equal 160 ns at the target 100 MHz clock. This is not an end-to-end latency '
      'or throughput measurement. The 156.25 us signal group delay describes the filter phase, not register transaction time.','SmallText')
    page()

    heading('6. Reproduction and submission')
    p('The repository README is the detailed project report and entry point. The board guide identifies the '
      'required production C files, official board preset, platform/domain configuration, UART settings, '
      'JTAG initialization, and expected hardware outputs.')
    p('python -m pip install -r requirements.txt<br/>'
      'python python/verify.py<br/>'
      'vivado -mode batch -source vivado/build.tcl<br/>'
      '# Build / launch the Cortex-A9 application in Vitis<br/>'
      'python python/capture_uart.py --port COM5<br/>'
      'python python/plot_results.py results/fpga_capture.csv','CodeText')
    p('Start the recorder before running the application. The recorder accepts only a complete board capture, '
      'checks all sample pairs and counters, and preserves partial recordings on failure. The plotting script '
      'labels the actual source and never replaces the recorded filtered samples with a Python filter output.')
    table([['Submission item','Current status'],['RTL, C, Python, tests, build Tcl','Included'],
           ['README report, printable report, run guide','Included'],
           ['Simulation plots/captures and local verification','Included'],
           ['10-15 minute presentation notes / demo script','Included'],
           ['Vivado/Vitis project folders, XSA, bitstream, ELF','Must be generated with vendor tools'],
           ['Physical FPGA samples / measured performance','Pending board run'],
           ['Demonstration video','Pending physical recording'],
           ['GitHub repository','Submit the actual repository URL and verify instructor access']],
          [3.8*inch,3.1*inch])
    p('The supplied guidelines print a deadline of December 13, 2026 at 11:59 PM without a timezone. '
      'Confirm the Canvas timezone. Preserve generated vendor project folders and actual board evidence in the final hand-in. '
      'The included submission checklist distinguishes source preparation from the physical requirements.')
    heading('References and provenance')
    p('Full source URLs, versions, and attribution appear in docs/REFERENCES.md. Principal references: '
      'the supplied ECE 520/L guidelines and FIR proposal; Digilent Zybo Z7 manual and board presets; '
      'Arm AXI specification; AMD UG835/UG1400 (2024.2); AMD embeddedsw UART/timer APIs; NumPy; Matplotlib; Yosys/YoWASP.', 'SmallText')
    p('The implementation and report were prepared with ChatGPT/Codex assistance. Coefficients and test vectors '
      'are reproducible from source. Current filtered data are simulator-produced. No physical measurement, '
      'vendor implementation result, or demonstration video has been fabricated.', 'SmallText')

    path=ROOT/'docs/project_report.pdf'
    def footer(canvas,doc):
        canvas.setStrokeColor(colors.HexColor('#dce4eb'));canvas.line(36,34,576,34)
        canvas.setFont('Helvetica',8);canvas.setFillColor(GRAY)
        canvas.drawString(36,22,'ECE 520/L | Zybo Z7-10 | Implementation and verification')
        canvas.drawRightString(576,22,str(doc.page))
    doc=SimpleDocTemplate(str(path),pagesize=letter,rightMargin=36,leftMargin=36,
                          topMargin=34,bottomMargin=44,title='16-tap FIR filter for Zybo Z7-10',
                          author='Eduardo Gallegos')
    doc.build(story,onFirstPage=footer,onLaterPages=footer)
    print(path)


if __name__=='__main__': main()
