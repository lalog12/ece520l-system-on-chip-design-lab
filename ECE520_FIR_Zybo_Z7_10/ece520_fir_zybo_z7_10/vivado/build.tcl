# Run from repository root: vivado -mode batch -source vivado/build.tcl
# Requires the Digilent Zybo Z7-10 board definition and Zynq-7000 device support.
set root [file normalize [file join [file dirname [info script]] ..]]
set build_dir [file join $root build vivado]
if {[file exists $build_dir]} {
    error "build/vivado already exists. Archive it, then remove it before rebuilding."
}
file mkdir $build_dir
if {[info exists ::env(DIGILENT_BOARD_REPO)]} {
    set_param board.repoPaths [list [file normalize $::env(DIGILENT_BOARD_REPO)]]
}
set boards [get_board_parts -quiet *:zybo-z7-10:*]
if {[llength $boards] == 0} {
    error "Zybo Z7-10 board files missing. See docs/BOARD_RUN.md."
}
set board [lindex [lsort -dictionary $boards] end]
source [file join $root vivado package_ip.tcl]
create_project fir_zybo_z7_10 [file join $build_dir project] -part xc7z010clg400-1
set_property board_part $board [current_project]
set_property target_language Verilog [current_project]
set_property ip_repo_paths [list [file join $build_dir ip]] [current_project]
update_ip_catalog
create_bd_design system
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps7]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external "FIXED_IO, DDR" apply_board_preset "1"} $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 {1} \
    CONFIG.PCW_EN_CLK0_PORT {1} CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {100.000000} \
    CONFIG.PCW_UART0_PERIPHERAL_ENABLE {0} CONFIG.PCW_UART1_PERIPHERAL_ENABLE {1} \
    CONFIG.PCW_UART1_UART1_IO {MIO 48 .. 49} CONFIG.PCW_UART1_BAUD_RATE {115200}] $ps
create_bd_cell -type ip -vlnv ece520.org:user:fir_axi:1.0 fir0
create_bd_cell -type ip -vlnv xilinx.com:ip:axi_interconnect:2.1 interconnect
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1}] [get_bd_cells interconnect]
create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 reset0
set_property CONFIG.C_EXT_RESET_HIGH 0 [get_bd_cells reset0]
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const0
set_property CONFIG.CONST_VAL 0 [get_bd_cells const0]
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const1
set_property CONFIG.CONST_VAL 1 [get_bd_cells const1]
connect_bd_intf_net [get_bd_intf_pins ps7/M_AXI_GP0] [get_bd_intf_pins interconnect/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins interconnect/M00_AXI] [get_bd_intf_pins fir0/S_AXI]
connect_bd_net [get_bd_pins ps7/FCLK_CLK0] [get_bd_pins ps7/M_AXI_GP0_ACLK] \
    [get_bd_pins interconnect/ACLK] [get_bd_pins interconnect/S00_ACLK] \
    [get_bd_pins interconnect/M00_ACLK] [get_bd_pins fir0/s_axi_aclk] \
    [get_bd_pins reset0/slowest_sync_clk]
connect_bd_net [get_bd_pins ps7/FCLK_RESET0_N] [get_bd_pins reset0/ext_reset_in]
connect_bd_net [get_bd_pins const1/dout] [get_bd_pins reset0/dcm_locked]
connect_bd_net [get_bd_pins const0/dout] [get_bd_pins reset0/aux_reset_in] [get_bd_pins reset0/mb_debug_sys_rst]
connect_bd_net [get_bd_pins reset0/interconnect_aresetn] [get_bd_pins interconnect/ARESETN]
connect_bd_net [get_bd_pins reset0/peripheral_aresetn] [get_bd_pins interconnect/S00_ARESETN] \
    [get_bd_pins interconnect/M00_ARESETN] [get_bd_pins fir0/s_axi_aresetn]
assign_bd_address -offset 0x43C00000 -range 0x00001000 \
    -target_address_space [get_bd_addr_spaces ps7/Data] [get_bd_addr_segs fir0/S_AXI/Reg] -force
validate_bd_design
save_bd_design
set bd_file [get_files system.bd]
generate_target all $bd_file
add_files -norecurse [make_wrapper -files $bd_file -top]
set_property top system_wrapper [current_fileset]
update_compile_order -fileset sources_1
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {error "Synthesis failed; inspect run logs."}
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error "Implementation failed; inspect run logs."}
open_run impl_1
file mkdir [file join $root results vivado]
report_utilization -hierarchical -file [file join $root results vivado utilization.rpt]
report_timing_summary -report_unconstrained -file [file join $root results vivado timing.rpt]
report_drc -file [file join $root results vivado drc.rpt]
set paths [get_timing_paths -delay_type max -max_paths 1]
if {[llength $paths]==0 || [get_property SLACK [lindex $paths 0]] < 0} {
    error "Routed design did not pass setup timing. Inspect results/vivado/timing.rpt."
}
set hold_paths [get_timing_paths -delay_type min -max_paths 1]
if {[llength $hold_paths]==0 || [get_property SLACK [lindex $hold_paths 0]] < 0} {
    error "Routed design did not pass hold timing. Inspect results/vivado/timing.rpt."
}
write_hw_platform -fixed -include_bit -force [file join $build_dir fir_zybo_z7_10.xsa]
puts "Generated XSA: [file join $build_dir fir_zybo_z7_10.xsa]"
puts "Keep the full build/vivado and Vitis workspace for the final submission."
