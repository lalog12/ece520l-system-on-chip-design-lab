# ECE 520: 16-tap FIR filter on Zybo Z7-10

This project implements a signed, fixed-point low-pass FIR filter in Verilog and controls it from a standalone ARM Cortex-A9 C application over AXI4-Lite. Python/Matplotlib plots the original input samples, captured filtered output, frequency content, and exact reference error.

**Current verification:** both RTL testbenches and the host C reference pass all 6,353 test vectors. The AXI test covers 31,827 transactions. Eight Python tests pass. Open-source 7-series synthesis passes. **Vivado/Vitis implementation and a physical Zybo run have not been performed. Included plots are explicitly labeled RTL simulation.** No measured FPGA timing, routed timing, or demonstration video is claimed.

This folder is prepared for the `final_project_fir/` directory in [the ECE 520 lab repository](https://github.com/lalog12/ece520l-system-on-chip-design-lab). Run the commands below from this FIR project folder.

## Professor's requested plot

![Original samples versus RTL simulated output](results/rtl_simulation_comparison.png)

The included plot uses output emitted by the Verilog simulator, rather than substituting a Python-generated output. `results/rtl_capture.csv` contains 1,536 two-tone input/output pairs. The 1 kHz component changes by -0.062 dB; the 12 kHz component changes by -51.193 dB. All simulated output samples match the integer reference exactly.

To produce the requested **physical FPGA** plot after running the board:

```bash
python python/capture_uart.py --port COM5
python python/plot_results.py results/fpga_capture.csv
```

Use your actual serial port. On Linux, a port might be `/dev/ttyUSB1`. Start capture **before** starting the application in Vitis. The plotting script writes `results/fpga_comparison.png`, `results/fpga_comparison.pdf`, and `results/fpga_metrics.json`. It reads the recorded output column, checks completeness and sample order, and compares against an independent integer reference. It never labels RTL simulation as an FPGA measurement.

## Design

| Property | Specification |
|---|---|
| Board / device | Digilent Zybo Z7-10 / `xc7z010clg400-1` |
| Processor | Zynq-7000 Cortex-A9, standalone, core 0 |
| PL clock target | 100 MHz from PS `FCLK_CLK0` |
| Interface | 32-bit AXI4-Lite, independent AW and W buffers |
| Peripheral base / aperture | `0x43C00000` / 4 KiB |
| Filter | 16-tap Hamming-windowed low-pass, nominal design cutoff 6 kHz |
| Signal sampling rate | Nominal 48 kHz for stored samples |
| Samples / coefficients | Signed 16-bit Q1.15 |
| Accumulation | Signed 40 bits; one reused 16 x 16 multiplier |
| Output arithmetic | Nearest rounding, ties away from zero; signed 16-bit saturation |
| MAC duration | 16 PL cycles after input acceptance |
| Group delay | 7.5 signal samples, or 156.25 us at nominal 48 kHz |

The application processes stored samples as fast as register transfers allow. The nominal 48 kHz defines signal frequencies and plot time; it is **not** a measured acquisition rate. FIR group delay, 16-cycle arithmetic latency, and end-to-end processor transfer time are different quantities.

The coefficient integers are:

```text
-42, -177, -406, -352, 669, 2961, 5846, 7885,
7885, 5846, 2961, 669, -352, -406, -177, -42
```

They sum to 32,768, giving exact unity DC gain before output quantization. The coefficient generator preserves symmetry. A nominal 6 kHz windowed-sinc cutoff is a design parameter, not a guaranteed -3 dB bandwidth or brick-wall transition.

## Register map

Addresses below are offsets from `0x43C00000`. The RTL decodes **full physical addresses**, matching the 32-bit interface and board software.

| Offset | Register | Access | Behavior |
|---|---|---|---|
| `0x00` | CONTROL | R/W | Write byte 0, bit 0 = 1 to clear history, pending result, counters, and in-flight MAC. Reads as zero. Other bits in byte 0 must be zero. |
| `0x04` | STATUS | R | Bit 0 busy; bit 1 result valid; bit 2 ready for input |
| `0x08` | INPUT_DATA | W | Signed input in bits 15:0; both lower byte strobes required; upper bytes ignored |
| `0x0C` | OUTPUT_DATA | R | Sign-extended result. A successful read consumes one result. Reading an empty result returns SLVERR. |
| `0x10` | SAMPLE_COUNT | R | Accepted inputs since clear; wraps at 2^32 |
| `0x14` | MAC_CYCLES | R | Busy MAC clocks since clear; wraps at 2^32 |
| `0x18` | ID | R | `0x46495210` |

Write INPUT_DATA only when STATUS.ready is set. An occupied core or unconsumed output produces SLVERR without modifying filter state. Wait for STATUS.valid, then read OUTPUT_DATA exactly once. Unsupported/misaligned addresses and read-only writes return SLVERR. `WSTRB=0` input writes are no-ops. Use clear between independent signal cases; do not clear between consecutive samples of one signal. Software uses serialized control operations and does not clear the core concurrently with data transfers.

## Reproduce verification

Install Python 3.10+, the packages below, Icarus Verilog (`iverilog`, `vvp`), and GCC or Clang. Example on Ubuntu:

```bash
sudo apt-get install iverilog gcc
python -m pip install -r requirements.txt
python python/verify.py
```

Optional C memory/undefined-behavior checks:

```bash
python python/verify.py --sanitizers
```

The delivered run used address and undefined-behavior sanitizers; leak checking was disabled because the execution environment does not support LeakSanitizer. The C filter uses no dynamic allocation. Tool overrides `IVERILOG`, `IVERILOG_LIB`, `VVP`, and `CC` are supported. Windows users can use WSL or supply compiler paths.

`python/verify.py` regenerates deterministic coefficients and vectors, runs both RTL testbenches, compiles/runs the C reference, checks board C syntax against declared legacy/SDT BSP APIs, runs the Python tests, and produces the simulation plots. The host BSP declarations are **compile-only checks**, not an ARM link or hardware emulator. Logs and version information are in `results/verification.txt` and `results/verification.json`.

For a packaging metadata regression without Vivado, run `tclsh tests/test_packaging.tcl` (requires Tcl 8.6). It exercises inferred-memory-map cleanup, the register aperture, AXI port mappings, and the clock/reset associations using a mock IPX object model. It does not verify the actual vendor API or replace `ipx::check_integrity` in Vivado. If an older download fails with duplicate `S_AXI` memory maps, follow the restart instructions in the board guide after replacing the packaging script.

Vivado's simulator is an alternative:

```bash
python python/generate.py
vivado -mode batch -source vivado/simulate.tcl
python python/plot_results.py results/rtl_capture.csv
```

For the optional open-source synthesis check, install Yosys with Xilinx support and run `yosys -l results/yosys_synthesis.txt synth/check.ys`. The included result maps the custom peripheral to one DSP48E1, 464 FDRE registers, and 373 LUT2-LUT6 cells. These are **Yosys mapping counts**, not Vivado utilization or routed timing, and exclude the processor, interconnect, and reset IP.

## Build and run on the board

Follow [docs/BOARD_RUN.md](docs/BOARD_RUN.md). Vivado Tcl commands and Vitis UI instructions are based on AMD 2024.2 documentation; the actual vendor flow has not been executed here. Record the exact release you use. The scripts require the Digilent **Zybo Z7-10** board definition; they apply its PS DDR/MIO preset rather than guessing memory timing.

```bash
vivado -mode batch -source vivado/build.tcl
```

This packages the custom IP, creates the Zynq system, builds the bitstream, checks setup/hold timing, exports `build/vivado/fir_zybo_z7_10.xsa`, and saves vendor reports if the run succeeds. Import the XSA into Vitis, use a standalone `ps7_cortexa9_0` domain, configure stdin/stdout to PS UART1, and import only the production C files listed in the guide.

The application performs exact validation, benchmarks 16 complete batches with UART outside the measured interval, and exports CSV with input, FPGA output, C output, counters, and timer metadata. Hardware timing includes reset, MMIO input transfer, status polling, and output reads. A speedup is reported only after real measurements exist. Per-sample AXI4-Lite overhead may make the accelerator slower than software; DMA/batching would be a later optimization.

## Package contents

| Folder | Contents |
|---|---|
| `rtl/` | Synthesizable FIR core, AXI wrapper, generated coefficient header |
| `software/` | Standalone processor application, platform setup, C reference, generated sample array, host reference test |
| `sim/` | Self-checking SystemVerilog core and AXI testbenches |
| `python/` | Generator, integer model, capture validator/recorder, Matplotlib plotting, verification, report generation |
| `data/` | Design parameters, stored input, nine deterministic test cases |
| `vivado/` | IP packaging, full board build, xsim scripts |
| `results/` | Simulation captures, plots, local verification logs, Yosys mapping evidence |
| `docs/` | Board run guide, report, presentation notes, demonstration steps, references |
| `tests/` | Python checks and compile-only host BSP declarations |

## Submission status

The course deadline is **December 13, 2026 at 11:59 PM**, as printed in the supplied guidelines; the document does not specify a timezone. Confirm the deadline timezone in Canvas.

| Required item | Status in this package |
|---|---|
| Hardware and software source | Included; locally tested as described above |
| README final project report | This file; printable report in `docs/project_report.pdf` |
| Instructions to run on Zynq board | Included in `docs/BOARD_RUN.md` |
| Simulation results | Included, with zero sample mismatches |
| FPGA implementation | Pending Vivado/Vitis build and actual board verification |
| Full Vivado/Vitis project folders | Generated only after the vendor build; keep and submit them |
| Measured FPGA sample comparison | Pending board run and capture |
| Vivado resource and timing analysis | Pending; open-source mapping is provided separately |
| Measured software/hardware performance | Pending board run; application records the required totals |
| Demonstration video / live evidence | Pending physical demonstration; script provided |
| GitHub repository link | Use the actual published repository URL; instructor access must be verified |

Do not submit simulation plots as physical FPGA evidence. After board verification, retain the raw capture, regenerate the FPGA plot, include the actual vendor reports and project folders, and update the report with the measured results. See [docs/DEMONSTRATION.md](docs/DEMONSTRATION.md) and [docs/REFERENCES.md](docs/REFERENCES.md).
