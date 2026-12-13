//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_COMP1_CONFIG__SV                        
    `define HLS_COMP1_CONFIG__SV                    
                                                            
    class hls_comp1_config extends uvm_object;            
                                                            
        int check_ena;                                      
        int cover_ena;                                      
        svr_pkg::svr_config port_A_cfg;
        svr_pkg::svr_config port_B_cfg;
        svr_pkg::svr_config port_Gt_cfg;
        svr_pkg::svr_config port_Eq_cfg;
        svr_pkg::svr_config port_Ls_cfg;

        `uvm_object_utils_begin(hls_comp1_config)         
        `uvm_field_object(port_A_cfg, UVM_DEFAULT)
        `uvm_field_object(port_B_cfg, UVM_DEFAULT)
        `uvm_field_object(port_Gt_cfg, UVM_DEFAULT)
        `uvm_field_object(port_Eq_cfg, UVM_DEFAULT)
        `uvm_field_object(port_Ls_cfg, UVM_DEFAULT)
        `uvm_field_int   (check_ena , UVM_DEFAULT)          
        `uvm_field_int   (cover_ena , UVM_DEFAULT)          
        `uvm_object_utils_end                               

        function new (string name = "hls_comp1_config");
            super.new(name);                                
            port_A_cfg = svr_pkg::svr_config::type_id::create("port_A_cfg");
            port_B_cfg = svr_pkg::svr_config::type_id::create("port_B_cfg");
            port_Gt_cfg = svr_pkg::svr_config::type_id::create("port_Gt_cfg");
            port_Eq_cfg = svr_pkg::svr_config::type_id::create("port_Eq_cfg");
            port_Ls_cfg = svr_pkg::svr_config::type_id::create("port_Ls_cfg");
        endfunction                                         
                                                            
    endclass                                                
                                                            
`endif                                                      
