cat << 'EOF' > Makefile
TOP_MODULE = top
PART_NUM   = xc7a35ticsg324-1L
RTL_SRCS   = RTL/top.sv
CPP_SRCS   = SDL/sim_main.cpp
XDC_FILE   = APR/pins.xdc

sim:
	verilator -Wall --cc $(RTL_SRCS) --exe $(CPP_SRCS) --build -j 0
	./obj_dir/V$(TOP_MODULE)

bit:
	mkdir -p build_vivado
	vivado -mode batch -nojournal -nolog -source APR/build.tcl

clean:
	rm -rf obj_dir build_vivado *.vcd
EOF

cat << 'EOF' > APR/build.tcl
set part_num "xc7a35ticsg324-1L"
set top_module "top"
set output_dir "./build_vivado"
file mkdir $output_dir

read_verilog -sv [glob ./RTL/*.sv]
read_xdc ./APR/pins.xdc

synth_design -top $top_module -part $part_num
report_utilization -file $output_dir/utilization_synth.rpt

opt_design
place_design
route_design

report_timing_summary -file $output_dir/timing_summary.rpt
report_utilization -file $output_dir/utilization_impl.rpt

write_bitstream -force $output_dir/$top_module.bit
EOF
