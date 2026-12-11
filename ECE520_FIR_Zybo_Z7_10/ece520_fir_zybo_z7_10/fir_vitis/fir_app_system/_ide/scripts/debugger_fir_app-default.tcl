# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\eduar\Documents\GitHub\school\ece520l\fir_vitis\fir_app_system\_ide\scripts\debugger_fir_app-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\eduar\Documents\GitHub\school\ece520l\fir_vitis\fir_app_system\_ide\scripts\debugger_fir_app-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351BE7A49A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351BE7A49A-13722093-0"}
fpga -file C:/Users/eduar/Documents/GitHub/school/ece520l/ECE520_FIR_Zybo_Z7_10/ece520_fir_zybo_z7_10/build/vivado/project/fir_zybo_z7_10.runs/impl_1/system_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/eduar/Documents/GitHub/school/ece520l/fir_vitis/fir_platform/export/fir_platform/hw/fir_reset_fixed.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/eduar/Documents/GitHub/school/ece520l/fir_vitis/fir_app/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/eduar/Documents/GitHub/school/ece520l/fir_vitis/fir_app/Debug/fir_app.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
