# Presentation and demonstration notes

Plan approximately 12 minutes. The board demonstration and recording must be made from an actual Zybo run. The currently included verification plots are simulation evidence.

| Time | Topic | What to show |
|---|---|---|
| 0:00-1:00 | Goal | Explain the original 16-tap FIR proposal and the professor's sample-comparison request. |
| 1:00-2:15 | Hardware/software architecture | Show processor, AXI4-Lite, FIR history/MAC, and UART export. Identify what runs on ARM versus FPGA. |
| 2:15-3:30 | Filter mathematics | Explain Q1.15 coefficients, unity coefficient sum, 1 kHz + 12 kHz test signal, and 7.5-sample group delay. |
| 3:30-4:45 | RTL arithmetic | Show the 16-cycle reused multiplier, 40-bit accumulation, rounding ties away from zero, and saturation. |
| 4:45-6:00 | AXI interface | Show register map, independent AW/W handling, ready/valid polling, and consuming each result once. |
| 6:00-7:00 | Verification | Show core and AXI PASS logs, 6,353 sample matches, 31,827 AXI transactions, C comparison, and independent Python tests. |
| 7:00-9:00 | Live board run | Show board identity, matching bitstream/ELF, UART capture started before run, and the complete captured sample count. |
| 9:00-10:00 | Professor's plot | Generate the physical FPGA comparison, identify both traces, explain startup/delay, and show zero integer error. |
| 10:00-11:00 | Resources and timing | Show actual Vivado reports and measured software/hardware totals. Distinguish core latency from transfer overhead. |
| 11:00-12:00 | Findings and limitations | Explain observed attenuation, measured speedup or slowdown, and why batching/DMA could improve transfer efficiency. |

## Recording sequence

1. Frame the actual Zybo Z7-10 and identify it.
2. Show a successful Vivado implementation and the resource/timing report.
3. Show the Vitis application build and target configuration.
4. Start the UART recorder, then launch the application.
5. Open the recorded CSV and show the metadata, first rows, last row, and end marker.
6. Run the plotting command and show original samples versus actual FPGA output, spectrum, and exact error.
7. Show measured hardware/software time including transfer overhead.
8. End with the repository and run instructions visible.

Use the recording format and length requested in Canvas. Save the resulting video with the submission. No physical demonstration recording is included in this source package.
