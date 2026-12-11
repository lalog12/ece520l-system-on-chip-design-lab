# ECE 520/L — Design Project Part 2: SPI Sensor SoC Integration

## Overview

This project integrates a custom SPI master into a Zynq-based system on the Zybo Z7-10 to read a Digilent Pmod ALS ambient light sensor. A bare-metal C application running on the ARM Cortex-A9 controls the peripheral through memory-mapped registers and displays sensor readings through an interactive serial menu.

## Design Summary

The Vivado block design connects the Zynq Processing System to the custom SPI Controller IP through an AXI interconnect. The PS supplies a 50 MHz clock, and a Processor System Reset block supplies the peripheral reset. The controller occupies a 64 KB address region beginning at `0x43C00000`; its SPI signals connect to Pmod JA.

The `spi_controller_v1_0_S00_AXI` module implements the register interface and instantiates `spi_master`. The SPI master combines a clock divider, finite state machine, chip-select controller, and shift register to perform 16-bit transfers. START and software reset are single-cycle commands. Transfer completion is latched until the status register is read, and received data is retained for software access.

The C application uses polling with a timeout and preserves SPI enable when starting a transfer. Its UART menu supports single reads, enable/disable, register display, divider configuration, 16-sample statistics, help, and software reset. Serial communication uses 115200 baud. The application extracts the light level with `(RX_DATA >> 5) & 0xFF` and restricts the divider to `0x06`–`0x18`. With a 50 MHz system clock, `SCLK = 50 MHz / [2 × (CLK_DIV + 1)]`; divider `0x18` produces 1 MHz.

## Verification and Results

![console](/images/verification.png)

| Resource | Used | Available | Utilization |
| --- | ---: | ---: | ---: |
| Slice LUTs | 434 | 17,600 | 2.47% |
| Slice registers | 579 | 35,200 | 1.64% |
| Block RAM tiles | 0 | 60 | 0.00% |
| DSPs | 0 | 80 | 0.00% |
| Bonded IOBs | 4 | 100 | 4.00% |

The routed timing report lists a 50 MHz clock, setup WNS of **13.454 ns**, hold WHS of **0.055 ns**, and zero total setup or hold violations. All specified timing constraints were met; external SPI timing remains subject to the limitation below.

Full reports: [Placed resource utilization](https://github.com/lalog12/ece520l-system-on-chip-design-lab/blob/main/spi_ctrl_soc_eg/spi_ctrl_soc_eg/spi_ctrl_soc_eg.runs/impl_1/design_1_wrapper_utilization_placed.rpt) and [Routed timing summary](https://github.com/lalog12/ece520l-system-on-chip-design-lab/blob/main/spi_ctrl_soc_eg/spi_ctrl_soc_eg/spi_ctrl_soc_eg.runs/impl_1/design_1_wrapper_timing_summary_routed.rpt).

## Known Issues or Limitations

No known issues

## References

- Digilent, [Zybo Z7 Reference Manual](https://digilent.com/reference/programmable-logic/zybo-z7/reference-manual).
- Digilent, [Pmod ALS Reference Manual](https://digilent.com/reference/pmod/pmodals/reference-manual).
- Texas Instruments, [ADC081S021 Datasheet](https://www.ti.com/lit/ds/symlink/adc081s021.pdf).
- AMD, [Creating and Packaging Custom IP (UG1118): Creating a New AXI4 Peripheral](https://docs.amd.com/r/2023.1-English/ug1118-vivado-creating-packaging-custom-ip/Creating-a-New-AXI4-Peripheral).
