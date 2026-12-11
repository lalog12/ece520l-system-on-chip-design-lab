# Vivado/xsim alternative to Icarus: vivado -mode batch -source vivado/simulate.tcl
set root [file normalize [file join [file dirname [info script]] ..]]
cd $root
file mkdir results
foreach top {tb_fir_core tb_fir_axi} {
    exec xvlog --sv -i rtl rtl/fir_core.v rtl/fir_axi.v sim/${top}.sv
    exec xelab $top -s ${top}_snapshot
    set output [exec xsim ${top}_snapshot -runall]
    puts $output
    if {[string first "PASS:" $output] < 0 || [string first "Fatal:" $output] >= 0} {
        error "Simulation $top failed. Inspect xsim.log."
    }
}
