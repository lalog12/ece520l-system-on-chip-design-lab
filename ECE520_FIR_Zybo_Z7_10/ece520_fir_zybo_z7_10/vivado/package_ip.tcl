# Called by build.tcl from Vivado. Packages the complete RTL as an AXI slave.
set ip_dir [file join $build_dir ip fir_axi]
create_project fir_ip [file join $build_dir ip_project] -part xc7z010clg400-1 -force
set_property target_language Verilog [current_project]
add_files [glob [file join $root rtl *.v]]
add_files [file join $root rtl fir_coefficients.vh]
set_property include_dirs [list [file join $root rtl]] [current_fileset]
set_property top fir_axi [current_fileset]
update_compile_order -fileset sources_1
ipx::package_project -root_dir $ip_dir -vendor ece520.org -library user \
    -taxonomy /UserIP -import_files -set_current true
set core [ipx::current_core]
set_property name fir_axi $core
set_property version 1.0 $core
set_property display_name {16-tap Q1.15 FIR AXI4-Lite} $core
set_property description {Sequential signed FIR, round-to-nearest ties away, saturation} $core

# Rebuild inferred interfaces and their separate memory maps explicitly.
# package_project infers a map from the s_axi_* ports. Removing its bus
# interface does not remove that map; Vivado treats map names case-insensitively.
foreach interface [ipx::get_bus_interfaces -of_objects $core] {
    ipx::remove_bus_interface [get_property NAME $interface] $core
}
foreach memory_map [ipx::get_memory_maps * -of_objects $core] {
    ipx::remove_memory_map [get_property NAME $memory_map] $core
}
set bus [ipx::add_bus_interface S_AXI $core]
set_property bus_type_vlnv xilinx.com:interface:aximm:1.0 $bus
set_property abstraction_type_vlnv xilinx.com:interface:aximm_rtl:1.0 $bus
set_property interface_mode slave $bus
foreach logical {AWADDR AWPROT AWVALID AWREADY WDATA WSTRB WVALID WREADY BRESP BVALID BREADY ARADDR ARPROT ARVALID ARREADY RDATA RRESP RVALID RREADY} {
    set mapping [ipx::add_port_map $logical $bus]
    set_property physical_name s_axi_[string tolower $logical] $mapping
}
set protocol [ipx::add_bus_parameter PROTOCOL $bus]
set_property value AXI4LITE $protocol
set_property slave_memory_map_ref S_AXI $bus
set map [ipx::add_memory_map S_AXI $core]
set block [ipx::add_address_block Reg $map]
set_property range 4096 $block
set_property width 32 $block
set_property usage register $block
foreach {name offset access} {
    CONTROL 0 read-write STATUS 4 read-only INPUT_DATA 8 write-only
    OUTPUT_DATA 12 read-only SAMPLE_COUNT 16 read-only MAC_CYCLES 20 read-only ID 24 read-only
} {
    set r [ipx::add_register $name $block]
    set_property address_offset $offset $r
    set_property size 32 $r
    set_property access $access $r
}
set clkbus [ipx::add_bus_interface s_axi_aclk $core]
set_property bus_type_vlnv xilinx.com:signal:clock:1.0 $clkbus
set_property abstraction_type_vlnv xilinx.com:signal:clock_rtl:1.0 $clkbus
set_property interface_mode slave $clkbus
set mapping [ipx::add_port_map CLK $clkbus]
set_property physical_name s_axi_aclk $mapping
foreach {key value} {
    ASSOCIATED_BUSIF S_AXI
    ASSOCIATED_RESET s_axi_aresetn
    FREQ_HZ 100000000
} {
    set parameter [ipx::add_bus_parameter $key $clkbus]
    set_property value $value $parameter
}
set resetbus [ipx::add_bus_interface s_axi_aresetn $core]
set_property bus_type_vlnv xilinx.com:signal:reset:1.0 $resetbus
set_property abstraction_type_vlnv xilinx.com:signal:reset_rtl:1.0 $resetbus
set_property interface_mode slave $resetbus
set mapping [ipx::add_port_map RST $resetbus]
set_property physical_name s_axi_aresetn $mapping
set parameter [ipx::add_bus_parameter POLARITY $resetbus]
set_property value ACTIVE_LOW $parameter
ipx::create_xgui_files $core
ipx::update_checksums $core
ipx::check_integrity $core
ipx::save_core $core
close_project
