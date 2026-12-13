//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Sun Dec 13 18:58:23 2026
//Host        : rissun57-HP-EliteBook-840-G2 running 64-bit Ubuntu 24.04.4 LTS
//Command     : generate_target bd_0.bd
//Design      : bd_0
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "bd_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "bd_0.hwdef" *) 
module bd_0
   (A,
    B,
    Eq,
    Gt,
    Ls,
    ap_rst);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.A DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.A, LAYERED_METADATA undef" *) input [0:0]A;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.B DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.B, LAYERED_METADATA undef" *) input [0:0]B;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.EQ DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.EQ, LAYERED_METADATA undef" *) output [0:0]Eq;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.GT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.GT, LAYERED_METADATA undef" *) output [0:0]Gt;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.LS DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.LS, LAYERED_METADATA undef" *) output [0:0]Ls;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.AP_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.AP_RST, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input ap_rst;

  wire [0:0]A;
  wire [0:0]B;
  wire [0:0]Eq;
  wire [0:0]Gt;
  wire [0:0]Ls;
  wire ap_rst;

  bd_0_hls_inst_0 hls_inst
       (.A(A),
        .B(B),
        .Eq(Eq),
        .Gt(Gt),
        .Ls(Ls),
        .ap_rst(ap_rst));
endmodule
