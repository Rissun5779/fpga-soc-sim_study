//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_COMP1_ENV__SV                                                                                   
    `define HLS_COMP1_ENV__SV                                                                               
                                                                                                                    
                                                                                                                    
    class hls_comp1_env extends uvm_env;                                                                          
                                                                                                                    
        hls_comp1_virtual_sequencer hls_comp1_virtual_sqr;                                                      
        hls_comp1_config hls_comp1_cfg;                                                                         
                                                                                                                    
        svr_pkg::svr_env#(1) env_master_svr_A;
        svr_pkg::svr_env#(1) env_master_svr_B;
        svr_pkg::svr_env#(1) env_slave_svr_Gt;
        svr_pkg::svr_env#(1) env_slave_svr_Eq;
        svr_pkg::svr_env#(1) env_slave_svr_Ls;
                                                                                                                    
        hls_comp1_reference_model   refm;                                                                         
                                                                                                                    
        hls_comp1_subsystem_monitor subsys_mon;                                                                   
                                                                                                                    
        `uvm_component_utils_begin(hls_comp1_env)                                                                 
        `uvm_field_object (env_master_svr_A,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_master_svr_B,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_Gt,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_Eq,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (env_slave_svr_Ls,  UVM_DEFAULT | UVM_REFERENCE)
        `uvm_field_object (refm, UVM_DEFAULT | UVM_REFERENCE)                                                       
        `uvm_field_object (hls_comp1_virtual_sqr, UVM_DEFAULT | UVM_REFERENCE)                                    
        `uvm_field_object (hls_comp1_cfg        , UVM_DEFAULT)                                                    
        `uvm_component_utils_end                                                                                    
                                                                                                                    
        function new (string name = "hls_comp1_env", uvm_component parent = null);                              
            super.new(name, parent);                                                                                
        endfunction                                                                                                 
                                                                                                                    
        extern virtual function void build_phase(uvm_phase phase);                                                  
        extern virtual function void connect_phase(uvm_phase phase);                                                
        extern virtual task          run_phase(uvm_phase phase);                                                    
                                                                                                                    
    endclass                                                                                                        
                                                                                                                    
    function void hls_comp1_env::build_phase(uvm_phase phase);                                                    
        super.build_phase(phase);                                                                                   
        hls_comp1_cfg = hls_comp1_config::type_id::create("hls_comp1_cfg", this);                           
                                                                                                                    
        hls_comp1_cfg.port_A_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_A  = svr_env#(1)::type_id::create("env_master_svr_A", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_A*", "cfg", hls_comp1_cfg.port_A_cfg);
        hls_comp1_cfg.port_A_cfg.prt_type = svr_pkg::AP_NONE;
        hls_comp1_cfg.port_A_cfg.is_active = svr_pkg::SVR_ACTIVE;
        hls_comp1_cfg.port_A_cfg.spec_cfg = svr_pkg::NORMAL;
        hls_comp1_cfg.port_A_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        hls_comp1_cfg.port_B_cfg.svr_type = svr_pkg::SVR_MASTER ;
        env_master_svr_B  = svr_env#(1)::type_id::create("env_master_svr_B", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_master_svr_B*", "cfg", hls_comp1_cfg.port_B_cfg);
        hls_comp1_cfg.port_B_cfg.prt_type = svr_pkg::AP_NONE;
        hls_comp1_cfg.port_B_cfg.is_active = svr_pkg::SVR_ACTIVE;
        hls_comp1_cfg.port_B_cfg.spec_cfg = svr_pkg::NORMAL;
        hls_comp1_cfg.port_B_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        hls_comp1_cfg.port_Gt_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_Gt  = svr_env#(1)::type_id::create("env_slave_svr_Gt", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_Gt*", "cfg", hls_comp1_cfg.port_Gt_cfg);
        hls_comp1_cfg.port_Gt_cfg.prt_type = svr_pkg::AP_NONE;
        hls_comp1_cfg.port_Gt_cfg.is_active = svr_pkg::SVR_ACTIVE;
        hls_comp1_cfg.port_Gt_cfg.spec_cfg = svr_pkg::NORMAL;
        hls_comp1_cfg.port_Gt_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        hls_comp1_cfg.port_Eq_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_Eq  = svr_env#(1)::type_id::create("env_slave_svr_Eq", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_Eq*", "cfg", hls_comp1_cfg.port_Eq_cfg);
        hls_comp1_cfg.port_Eq_cfg.prt_type = svr_pkg::AP_NONE;
        hls_comp1_cfg.port_Eq_cfg.is_active = svr_pkg::SVR_ACTIVE;
        hls_comp1_cfg.port_Eq_cfg.spec_cfg = svr_pkg::NORMAL;
        hls_comp1_cfg.port_Eq_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 
        hls_comp1_cfg.port_Ls_cfg.svr_type = svr_pkg::SVR_SLAVE ;
        env_slave_svr_Ls  = svr_env#(1)::type_id::create("env_slave_svr_Ls", this);
        uvm_config_db#(svr_pkg::svr_config)::set(this, "env_slave_svr_Ls*", "cfg", hls_comp1_cfg.port_Ls_cfg);
        hls_comp1_cfg.port_Ls_cfg.prt_type = svr_pkg::AP_NONE;
        hls_comp1_cfg.port_Ls_cfg.is_active = svr_pkg::SVR_ACTIVE;
        hls_comp1_cfg.port_Ls_cfg.spec_cfg = svr_pkg::NORMAL;
        hls_comp1_cfg.port_Ls_cfg.reset_level = svr_pkg::RESET_LEVEL_HIGH;
 



        refm = hls_comp1_reference_model::type_id::create("refm", this);


        uvm_config_db#(hls_comp1_reference_model)::set(this, "*", "refm", refm);


        `uvm_info(this.get_full_name(), "set reference model by uvm_config_db", UVM_LOW)


        subsys_mon = hls_comp1_subsystem_monitor::type_id::create("subsys_mon", this);


        hls_comp1_virtual_sqr = hls_comp1_virtual_sequencer::type_id::create("hls_comp1_virtual_sqr", this);
        `uvm_info(this.get_full_name(), "build_phase done", UVM_LOW)
    endfunction


    function void hls_comp1_env::connect_phase(uvm_phase phase);
        super.connect_phase(phase);


        hls_comp1_virtual_sqr.svr_port_A_sqr = env_master_svr_A.m_agt.sqr;
        env_master_svr_A.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_A_imp);
 
        hls_comp1_virtual_sqr.svr_port_B_sqr = env_master_svr_B.m_agt.sqr;
        env_master_svr_B.m_agt.mon.item_collect_port.connect(subsys_mon.svr_master_B_imp);
 
        hls_comp1_virtual_sqr.svr_port_Gt_sqr = env_slave_svr_Gt.s_agt.sqr;
        env_slave_svr_Gt.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_Gt_imp);
 
        hls_comp1_virtual_sqr.svr_port_Eq_sqr = env_slave_svr_Eq.s_agt.sqr;
        env_slave_svr_Eq.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_Eq_imp);
 
        hls_comp1_virtual_sqr.svr_port_Ls_sqr = env_slave_svr_Ls.s_agt.sqr;
        env_slave_svr_Ls.s_agt.mon.item_collect_port.connect(subsys_mon.svr_slave_Ls_imp);
 
        refm.hls_comp1_cfg = hls_comp1_cfg;
        `uvm_info(this.get_full_name(), "connect phase done", UVM_LOW)
    endfunction


    task hls_comp1_env::run_phase(uvm_phase phase);
        `uvm_info(this.get_full_name(), "hls_comp1_env is running", UVM_LOW)
    endtask


`endif
