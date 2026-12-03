# Overview
This project implements a 16-bit SPI master in Verilog for communication between an FPGA and an SPI peripheral, such as an ADC. The controller operates in SPI Mode 3, where the serial clock is idle high and data is transferred MSB first. Data is transmitted through MOSI and received through MISO, while an active-low chip select controls peripheral selection. Vivado testbenches are used to observe reset behavior, data transfers, chip-select timing, and the handling of start requests.

# Design Summary
The architecture consists of four RTL submodules: spi_clk_div, spi_shift_reg, spi_cs_ctrl, and spi_fsm. The clock divider controls the transfer speed, the shift register transmits and receives 16-bit data, and the chip-select controller manages cs_n. The FSM coordinates the transfer through the IDLE, TRANSFER, and DONE states, counts 16 rising-edge enables, and generates the control, busy, and done signals. All registers update on the rising edge of the system clock and use an active-low synchronous reset. The spi_master module connects the four submodules using wires and contains no additional logic.

# Verification and Results

## SPI Clock Divider Simulation
![alt text](images/spi_clk_dvd_sim.png)

## SPI Chip Select Controller Simulation
![alt text](images/spi_cs_cntr_sim.png)

## SPI Finite State Machine Simulation
![alt text](images/spi_fsm_sim.png)

## SPI Shift Register Simulation
![alt text](images/spi_shift_reg_sim.png)

## SPI Master Tx Rx Simulation 1
![alt text](images/spi_master_tx_sim_1.png)

## SPI Master Tx Rx Simulation 2
![alt text](images/spi_master_tx_sim_2.png)

## Utilization Report
![alt text](images/util_1.png)
![alt text](images/util_2.png)
![alt text](images/util_3.png)
![alt text](images/util_4.png)
![alt text](images/util_5.png)

## Timing Summary
![alt text](images/timing_sum.png)

# Known Issues or Limitations
No known issues or limitations.

# References

[Zybo Z7](https://digilent.com/reference/programmable-logic/zybo-z7/start?srsltid=AYCX9vKc9fuj5nFy_76BSVL0tkSHV4Yjg7CE__kFGr0PJLb6IpLrEE1r)

[SPI Overview](https://www.analog.com/en/resources/analog-dialogue/articles/introduction-to-spi-interface.html)