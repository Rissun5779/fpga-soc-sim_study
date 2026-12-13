// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Sun Dec 13 19:03:00 2026
// Host        : rissun57-HP-EliteBook-840-G2 running 64-bit Ubuntu 24.04.4 LTS
// Command     : write_verilog -force -mode synth_stub
//               /media/rissun57/Data1/verilator-virt-fpga/HLS/thresh_accel/thresh_accel/hls/impl/verilog/project.gen/sources_1/bd/bd_0/ip/bd_0_hls_inst_0/bd_0_hls_inst_0_stub.v
// Design      : bd_0_hls_inst_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "bd_0_hls_inst_0,hls_comp1,{}" *) (* CORE_GENERATION_INFO = "bd_0_hls_inst_0,hls_comp1,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=hls,x_ipName=hls_comp1,x_ipVersion=1.0,x_ipCoreRevision=2114915577,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "HLS" *) (* X_CORE_INFO = "hls_comp1,Vivado 2026.1" *) (* hls_module = "yes" *) 
module bd_0_hls_inst_0(A, B, Gt, Eq, Ls, ap_rst)
/* synthesis syn_black_box black_box_pad_pin="A[0:0],B[0:0],Gt[0:0],Eq[0:0],Ls[0:0],ap_rst" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 A DATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME A, LAYERED_METADATA undef" *) input [0:0]A;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 B DATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME B, LAYERED_METADATA undef" *) input [0:0]B;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 Gt DATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Gt, LAYERED_METADATA undef" *) output [0:0]Gt;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 Eq DATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Eq, LAYERED_METADATA undef" *) output [0:0]Eq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 Ls DATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Ls, LAYERED_METADATA undef" *) output [0:0]Ls;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input ap_rst;
endmodule
