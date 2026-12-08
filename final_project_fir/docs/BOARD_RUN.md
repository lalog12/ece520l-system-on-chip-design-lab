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

## 6. Produce the professor's plot

```bash
python python/plot_results.py results/fpga_capture.csv
```

Inspect the resulting PNG/PDF and `results/fpga_metrics.json`. Required correctness result: zero FPGA mismatches, zero captured C-reference mismatches, and zero maximum absolute integer error. A mismatch is reported as a nonzero exit code and an error plot.

The first panel shows original and FPGA samples at their **causal** indices; it does not remove the 7.5-sample filter delay. The spectrum excludes the first 32 samples and uses a Hann window. Named tone gains are computed only if the input matches the known two-tone stimulus; the gain calculation uses a joint sine/cosine least-squares fit.

If using a saved terminal log instead of the recorder, it must contain exactly one complete `# source=fpga` block through `# end_capture=1`. Preamble text is allowed. Keep the raw terminal log as evidence.

## 7. Measure and submit

Read actual LUT/FF/DSP/BRAM counts, worst setup/hold slack, and unconstrained paths from the vendor reports. Record the CPU frequency, nominal PL frequency, cache state, compiler flags, and exact releases. The timer frequency is recorded from the BSP's `COUNTS_PER_SECOND`, rather than assumed to equal the CPU or PL frequency.

The plotting tool computes:

```text
software us/sample = software_total_ticks * 1e6 / (timer_frequency_hz * repetitions * samples)
hardware us/sample = hardware_total_ticks * 1e6 / (timer_frequency_hz * repetitions * samples)
end-to-end speedup = software_total_ticks / hardware_total_ticks
```

Hardware timing includes core clear, input writes, polling, and output reads. Do not use the 16-cycle MAC duration alone as the end-to-end hardware time. A speedup below 1 is a valid result and should be discussed honestly.

Submit the actual GitHub repository URL with instructor access, README/report, full generated Vivado and Vitis project folders, raw FPGA capture and plot, vendor reports, and demonstration video. Generated vendor workspaces are intentionally excluded from routine source commits by `.gitignore`; include them in the course submission archive or attach them as repository release assets. The source scripts do not substitute for the required generated project folders.
