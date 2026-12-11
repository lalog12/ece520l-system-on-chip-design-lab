# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\eduar\Documents\GitHub\school\ece520l\fir_vitis\fir_platform\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\eduar\Documents\GitHub\school\ece520l\fir_vitis\fir_platform\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {fir_platform}\
-hw {C:\Users\eduar\Documents\GitHub\school\ece520l\ECE520_FIR_Zybo_Z7_10\ece520_fir_zybo_z7_10\build\vivado\fir_zybo_z7_10.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/eduar/Documents/GitHub/school/ece520l/fir_vitis}

platform write
platform generate -domains 
platform active {fir_platform}
platform generate
platform config -updatehw {C:/Users/eduar/Documents/GitHub/school/ece520l/ECE520_FIR_Zybo_Z7_10/ece520_fir_zybo_z7_10/build/vivado/project/fir_reset_fixed.xsa}
platform generate -domains 
