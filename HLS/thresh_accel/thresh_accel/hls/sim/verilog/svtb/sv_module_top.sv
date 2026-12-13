//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef SV_MODULE_TOP_SV
`define SV_MODULE_TOP_SV


`timescale 1ns/1ps


`include "uvm_macros.svh"
import uvm_pkg::*;
import file_agent_pkg::*;
import svr_pkg::*;
import hls_comp1_subsystem_pkg::*;
`include "hls_comp1_subsys_test_sequence_lib.sv"
`include "hls_comp1_test_lib.sv"


module sv_module_top;


    misc_interface              misc_if ( .clock(apatb_hls_comp1_top.AESL_clock), .reset(apatb_hls_comp1_top.AESL_reset) );
    initial begin
        uvm_config_db #(virtual misc_interface)::set(null, "uvm_test_top.top_env.*", "misc_if", misc_if);
    end


    svr_if #(1)  svr_A_if    (.clk  (apatb_hls_comp1_top.AESL_clock), .rst(apatb_hls_comp1_top.AESL_reset));
    assign apatb_hls_comp1_top.A = svr_A_if.data[0:0];
    assign svr_A_if.ready = svr_A_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_A.*", "vif", svr_A_if);
    end


    svr_if #(1)  svr_B_if    (.clk  (apatb_hls_comp1_top.AESL_clock), .rst(apatb_hls_comp1_top.AESL_reset));
    assign apatb_hls_comp1_top.B = svr_B_if.data[0:0];
    assign svr_B_if.ready = svr_B_if.valid & misc_if.tb2dut_ap_start;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_master_svr_B.*", "vif", svr_B_if);
    end


    svr_if #(1)  svr_Gt_if    (.clk  (apatb_hls_comp1_top.AESL_clock), .rst(apatb_hls_comp1_top.AESL_reset));
    assign svr_Gt_if.data[0:0] = apatb_hls_comp1_top.Gt;
    assign svr_Gt_if.valid = misc_if.dut2tb_ap_done;
    assign svr_Gt_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_slave_svr_Gt.*", "vif", svr_Gt_if);
    end


    svr_if #(1)  svr_Eq_if    (.clk  (apatb_hls_comp1_top.AESL_clock), .rst(apatb_hls_comp1_top.AESL_reset));
    assign svr_Eq_if.data[0:0] = apatb_hls_comp1_top.Eq;
    assign svr_Eq_if.valid = misc_if.dut2tb_ap_done;
    assign svr_Eq_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_slave_svr_Eq.*", "vif", svr_Eq_if);
    end


    svr_if #(1)  svr_Ls_if    (.clk  (apatb_hls_comp1_top.AESL_clock), .rst(apatb_hls_comp1_top.AESL_reset));
    assign svr_Ls_if.data[0:0] = apatb_hls_comp1_top.Ls;
    assign svr_Ls_if.valid = misc_if.dut2tb_ap_done;
    assign svr_Ls_if.ready = misc_if.dut2tb_ap_done;
    initial begin
        uvm_config_db #( virtual svr_if#(1) )::set(null, "uvm_test_top.top_env.env_slave_svr_Ls.*", "vif", svr_Ls_if);
    end


    initial begin
        run_test();
    end
endmodule
`endif
