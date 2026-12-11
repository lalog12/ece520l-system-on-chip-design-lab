# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\eduar\Documents\GitHub\school\ece520l\spi_ctrl_soc_eg_vitis\spi_platform_eg\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\eduar\Documents\GitHub\school\ece520l\spi_ctrl_soc_eg_vitis\spi_platform_eg\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {spi_platform_eg}\
-hw {C:\Users\eduar\Documents\GitHub\school\ece520l\spi_ctrl_soc_eg\spi_ctrl_soc_eg\design_1_wrapper.xsa}\
-out {C:/Users/eduar/Documents/GitHub/school/ece520l/spi_ctrl_soc_eg_vitis}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {spi_platform_eg}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
platform generate
