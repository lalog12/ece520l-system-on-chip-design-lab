# References and provenance

Sources were consulted on December 7, 2026. Vendor documentation versions identify the intended workflow; they do not establish that the vendor tools were executed.

1. **Supplied course document:** `ece520_fall26_final_project_guidelines_ann.pdf`, California State University, Northridge, ECE 520/L, Fall 2026. Source for required hardware/software co-design, board implementation, repository/README, run instructions, report, project folders, demonstration, and due date.
2. **Supplied proposal:** `For my ECE 520 SoC Design project.pdf`. Source for the 16-tap FIR, Zybo board, ARM C application, Verilog accelerator, AXI control, software reference, correctness tests, and performance/resource comparison.
3. **Digilent, Zybo Z7 Board Reference Manual**, rev. B, February 21, 2018: https://digilent.com/reference/_media/reference/programmable-logic/zybo-z7/zybo-z7_rm.pdf . Board variants, device identity, USB-UART, clocks, and configuration. Consult current revision-specific information on the Digilent site for your board.
4. **Digilent, vivado-boards:** https://github.com/Digilent/vivado-boards . Official board preset and installation instructions. Zybo Z7-10 preset inspected at `new/board_files/zybo-z7-10/A.0/preset.xml`; it enables UART1 on MIO48/MIO49. The project uses the installed board preset and does not redistribute that repository.
5. **Arm, AMBA AXI and ACE Protocol Specification, IHI 0022H:** https://developer.arm.com/documentation/ihi0022/h . AXI channel separation and valid/ready handshakes. See also AMD's AXI introduction: https://adaptivesupport.amd.com/s/article/1053914?language=en_US .
6. **AMD, UG835, Vivado Tcl Command Reference Guide, 2024.2:** https://docs.amd.com/r/2024.2-English/ug835-vivado-tcl-commands/write_hw_platform . XSA export with the bitstream.
7. **AMD, UG1400, Vitis Embedded Software Development, 2024.2:** https://docs.amd.com/r/2024.2-English/ug1400-vitis-embedded/Creating-an-Application-Component . Platform/domain/application workflow.
8. **AMD/Xilinx, embeddedsw, xilinx_v2024.2:** https://github.com/Xilinx/embeddedsw/tree/xilinx_v2024.2 . UART lookup API and Cortex-A9 timer definitions were checked in `XilinxProcessorIPLib/drivers/uartps/src/xuartps_sinit.c` and `lib/bsp/standalone/src/arm/cortexa9/xtime_l.h`.
9. **Matplotlib, pyplot.subplots and savefig:** https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.subplots.html and https://matplotlib.org/stable/api/_as_gen/matplotlib.pyplot.savefig.html . Plotting and image/PDF export APIs.
10. **NumPy, sinc:** https://numpy.org/doc/stable/reference/generated/numpy.sinc.html . The coefficient generator uses NumPy's normalized sinc convention, `sin(pi*x)/(pi*x)`.
11. **Yosys and YoWASP:** https://yosyshq.net/yosys/ and https://github.com/YoWASP/yosys . Open-source synthesis and 7-series primitive mapping. The delivered log records the actual version.
