//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`timescale 1ns/1ps 

`ifndef HLS_COMP1_SUBSYSTEM_PKG__SV          
    `define HLS_COMP1_SUBSYSTEM_PKG__SV      
                                                     
    package hls_comp1_subsystem_pkg;               
                                                     
        import uvm_pkg::*;                           
        import file_agent_pkg::*;                    
        import svr_pkg::*;
                                                     
        `include "uvm_macros.svh"                  
                                                     
        `include "hls_comp1_config.sv"           
        `include "hls_comp1_reference_model.sv"  
        `include "hls_comp1_scoreboard.sv"       
        `include "hls_comp1_subsystem_monitor.sv"
        `include "hls_comp1_virtual_sequencer.sv"
        `include "hls_comp1_pkg_sequence_lib.sv" 
        `include "hls_comp1_env.sv"              
                                                     
    endpackage                                       
                                                     
`endif                                               
