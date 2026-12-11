# Live Demo Recording

[YouTube Demo](https://www.youtube.com/watch?v=QnszYYsSIdk)

# ECE 520: 16-tap FIR filter on Zybo Z7-10

This project implements a signed, fixed-point low-pass FIR filter in Verilog and controls it from a standalone ARM Cortex-A9 C application over AXI4-Lite. Python/Matplotlib plots the original input samples, captured filtered output, frequency content, and exact reference error.

**Current verification:** both RTL testbenches and the host C reference pass all 6,353 test vectors. The AXI test covers 31,827 transactions. Eight Python tests pass. Open-source 7-series synthesis passes. **Vivado/Vitis implementation and a physical Zybo run have not been performed. Included plots are explicitly labeled RTL simulation.** No measured FPGA timing, routed timing, or demonstration video is claimed.

This folder is prepared for the `final_project_fir/` directory in [the ECE 520 lab repository](https://github.com/lalog12/ece520l-system-on-chip-design-lab). Run the commands below from this FIR project folder.

## Professor's requested plot

![Original samples versus RTL simulated output](results/ece520_final_proj_prof_req.png)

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

# Zybo Z7-10 build and run instructions

These instructions target the Zybo **Z7-10**, not the original Zybo or the Z7-20. The vendor build/run is unverified until you execute it. The local evidence covers RTL simulation, host C verification, and open-source synthesis.

## 1. Install tools and board definition

Use matching Vivado and Vitis releases with Zynq-7000 / `xc7z010clg400-1` device support. AMD 2024.2 documentation is the reference for these instructions. Later UI labels may differ. Record the release and build number in your report.

Install the official Digilent board definitions from https://github.com/Digilent/vivado-boards using Digilent's installation instructions. The required definition is `zybo-z7-10`. If the files are outside Vivado's normal search path, set `DIGILENT_BOARD_REPO` to the clone's **new/board_files** directory before starting Vivado. Examples:

```bash
export DIGILENT_BOARD_REPO=/path/to/vivado-boards/new/board_files
```

In a Windows PowerShell environment started from the Vivado installation's settings:

```powershell
$env:DIGILENT_BOARD_REPO = 'C:/tools/vivado-boards/new/board_files'
```

Do not use another board's DDR preset. The build selects `*:zybo-z7-10:*` and stops if it is missing.

## 2. Reproduce the source tests

From this FIR project folder:

```bash
python -m pip install -r requirements.txt
python python/verify.py
```

Expected core and AXI sample counts: 6,353 each, with zero mismatches. The C reference must also pass. The plot currently produced by this command is an RTL simulation result.

## 3. Build the hardware

Run from a shell with Vivado on PATH:

```bash
vivado -mode batch -source vivado/build.tcl
```

The script refuses to overwrite an existing `build/vivado`; archive an earlier build before intentionally removing it. It packages the Verilog IP, applies the official board PS preset, enables `M_AXI_GP0`, generates a 100 MHz fabric clock, connects the active-low reset through `proc_sys_reset`, and assigns the peripheral to `0x43C00000` with a 4 KiB aperture.

Expected successful outputs:

| Path | Purpose |
|---|---|
| `build/vivado/project/fir_zybo_z7_10.xpr` | Vivado project |
| `build/vivado/project/fir_zybo_z7_10.runs/impl_1/system_wrapper.bit` | FPGA bitstream |
| `build/vivado/fir_zybo_z7_10.xsa` | Fixed hardware platform, including bitstream |
| `results/vivado/utilization.rpt` | Actual vendor resource utilization |
| `results/vivado/timing.rpt` | Routed setup, hold, and unconstrained-path summary |
| `results/vivado/drc.rpt` | Design rule checks |

Check the Vivado log for errors and critical warnings. Review unconstrained paths in addition to setup/hold slack; the script's automatic checks do not replace timing-constraint review. Do not downgrade DRC errors to force bitstream generation. Preserve the entire generated project, packaged IP, XSA, bitstream, and logs for submission.

### Restart after the IP packaging memory-map error

An earlier packaging script removed inferred AXI interfaces but left their inferred memory maps. In Vivado 2023.1 this produced `Found more than one memory_map with the same name: S_AXI`. The corrected `vivado/package_ip.tcl` removes all inferred memory maps before creating the single explicit S_AXI map, and supplies the 100 MHz clock interface parameter.

Replace that script with the corrected copy. Close the open Vivado project, rename the generated `build/vivado` directory to a unique backup such as `build/vivado_failed_1`, then run `vivado/build.tcl` again. Retain the `rtl`, `software`, `data`, and `vivado` source directories. The build script intentionally refuses to reuse an existing `build/vivado` directory, so updating the packaging script alone is insufficient for a fresh run.

The Tcl metadata regression in `tests/test_packaging.tcl` checks inferred-map cleanup and required metadata with a mock IPX object model. It is not a Vivado implementation run. The actual Vivado integrity check and board build must still pass on the installed vendor tools.

## 4. Create the processor application

For Vitis Unified IDE, use the flow below. For Classic Vitis, the corresponding objects are a hardware platform, a standalone domain, and an Empty Application.

1. Create a workspace at `vitis_workspace/`.
2. Choose **File > New Component > Platform**, import the generated XSA, select processor **ps7_cortexa9_0**, and create a **standalone** domain. Use the same tool release that produced the XSA.
3. In the domain's BSP settings, set **stdin** and **stdout** to **ps7_uart_1**, then build the platform. The physical UART1 base is `0xE0001000`; only UART1 is enabled. In legacy BSP macro names, the sole UART driver instance is numbered 0 even though the physical peripheral is UART1.
4. Choose **File > New Component > Application**, select the new platform/domain, and use an empty application. Import exactly:

   - `software/main.c`
   - `software/platform.c` and `software/platform.h`
   - `software/fir_reference.c` and `software/fir_reference.h`
   - `software/coefficients.h`
   - `software/samples.h`

5. Remove any empty-template `main.c`, `helloworld.c`, or duplicate platform files. Do **not** import `software/test_reference.c` or anything in `tests/bsp_stubs/`.
6. Use C11 (or GNU11), optimization `-O2`, and leave link-time optimization disabled so the timing comparison remains easy to inspect. Use the platform-generated linker script with code/data/stack in PS DDR. A stack of at least 16 KiB and heap of 16 KiB is sufficient for this application and normal stdio use; verify the final link map.
7. Build the application. Standard `printf` is used for complete CSV and 64-bit timer fields; do not replace it with `xil_printf`, which does not support all these format specifiers.

The supplied `platform.c` initializes PS UART1 to 115200 baud and enables instruction/data caches. Both legacy and SDT UART lookup forms are supported. Host compilation used declaration stubs only; the actual generated BSP must compile and link successfully here.

## 5. Program and capture

1. Connect the board's USB JTAG/UART port with a data-capable USB cable and power the board according to Digilent's manual. Select the documented **JTAG boot mode** for your board revision while power is off.
2. Start the Vitis hardware server and select the Zybo's Zynq device.
3. Configure the launch to initialize the PS/DDR with the XSA-generated initialization or FSBL, program the **matching** FPGA bitstream, and run the application on Cortex-A9 core 0. DDR and fabric clock initialization must occur before executing the application.
4. Determine the actual UART port in Windows Device Manager or the Linux serial-device listing. Use **115200 baud, 8 data bits, no parity, 1 stop bit, no hardware flow control**. Only one program may own the serial port.
5. Start the recorder before resuming the application:

```bash
python python/capture_uart.py --port COM5
```

6. Run/resume the application. It validates one batch, times 16 more batches without UART printing in the timed section, checks the final output, and sends 1,536 sample rows. The recorder waits for `# source=fpga`, validates the end marker, checks all values and metadata, and saves `results/fpga_capture.csv` only after successful verification. The default capture timeout is 120 seconds; `--timeout` is configurable.

If the application emits `ERROR:`, stop and correct the issue. A missing UART message can indicate BSP stdout selection, the COM port, PS initialization, UART setup failure, or a missing/wrong bitstream. An ID mismatch indicates that `0x43C00018` does not contain `0x46495210`. Never access an uninitialized AXI bus before the fabric clock/reset are configured.
