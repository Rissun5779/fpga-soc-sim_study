
/media/rissun57/Data1/Xilinx/2026.1/Vivado/bin/xelab xil_defaultlib.apatb_hls_comp1_top xil_defaultlib.glbl -Oenable_linking_all_libraries  -prj hls_comp1.prj -L smartconnect_v1_0 -L axi_protocol_checker_v1_1_12 -L axi_protocol_checker_v1_1_13 -L axis_protocol_checker_v1_1_11 -L axis_protocol_checker_v1_1_12 -L xil_defaultlib -L unisims_ver -L xpm  -L floating_point_v7_1_22 -L floating_point_v7_0_27 --lib "ieee_proposed=./ieee_proposed"  -L uvm -relax -i ./svr -i ./svtb -i ./file_agent -i ./hls_comp1_subsystem -s hls_comp1 
/media/rissun57/Data1/Xilinx/2026.1/Vivado/bin/xsim -testplusarg "UVM_VERBOSITY=UVM_NONE" -testplusarg "UVM_TESTNAME=hls_comp1_test_lib" -testplusarg "UVM_TIMEOUT=20000000000000" --noieeewarnings hls_comp1 -tclbatch hls_comp1.tcl 

