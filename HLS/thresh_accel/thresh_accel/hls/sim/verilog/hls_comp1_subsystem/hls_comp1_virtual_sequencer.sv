//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_COMP1_VIRTUAL_SEQUENCER__SV                        
    `define HLS_COMP1_VIRTUAL_SEQUENCER__SV                    
                                                                       
    class hls_comp1_virtual_sequencer extends uvm_sequencer;         
        svr_master_sequencer#(1) svr_port_A_sqr;
        svr_master_sequencer#(1) svr_port_B_sqr;
        svr_slave_sequencer#(1) svr_port_Gt_sqr;
        svr_slave_sequencer#(1) svr_port_Eq_sqr;
        svr_slave_sequencer#(1) svr_port_Ls_sqr;
 
        function new (string name, uvm_component parent);              
            super.new(name, parent);                                   
            //`uvm_info(this.get_full_name(), "new is called", UVM_LOW)
        endfunction                                                    
                                                                       
        `uvm_component_utils_begin(hls_comp1_virtual_sequencer)      
        `uvm_component_utils_end                                       
                                                                       
    endclass

`endif
