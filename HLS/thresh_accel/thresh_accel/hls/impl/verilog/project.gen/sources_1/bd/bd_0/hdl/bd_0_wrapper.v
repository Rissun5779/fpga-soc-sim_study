//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Sun Dec 13 18:58:23 2026
//Host        : rissun57-HP-EliteBook-840-G2 running 64-bit Ubuntu 24.04.4 LTS
//Command     : generate_target bd_0_wrapper.bd
//Design      : bd_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_0_wrapper
   (A,
    B,
    Eq,
    Gt,
    Ls,
    ap_rst);
  input [0:0]A;
  input [0:0]B;
  output [0:0]Eq;
  output [0:0]Gt;
  output [0:0]Ls;
  input ap_rst;

  wire [0:0]A;
  wire [0:0]B;
  wire [0:0]Eq;
  wire [0:0]Gt;
  wire [0:0]Ls;
  wire ap_rst;

  bd_0 bd_0_i
       (.A(A),
        .B(B),
        .Eq(Eq),
        .Gt(Gt),
        .Ls(Ls),
        .ap_rst(ap_rst));
endmodule
