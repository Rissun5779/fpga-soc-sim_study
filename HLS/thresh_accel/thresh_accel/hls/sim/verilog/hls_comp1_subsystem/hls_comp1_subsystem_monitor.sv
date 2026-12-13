//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================

`ifndef HLS_COMP1_SUBSYSTEM_MONITOR_SV
`define HLS_COMP1_SUBSYSTEM_MONITOR_SV

`uvm_analysis_imp_decl(_svr_master_A)
`uvm_analysis_imp_decl(_svr_master_B)
`uvm_analysis_imp_decl(_svr_slave_Gt)
`uvm_analysis_imp_decl(_svr_slave_Eq)
`uvm_analysis_imp_decl(_svr_slave_Ls)

class hls_comp1_subsystem_monitor extends uvm_component;

    hls_comp1_reference_model refm;
    hls_comp1_scoreboard scbd;

    `uvm_component_utils_begin(hls_comp1_subsystem_monitor)
    `uvm_component_utils_end

    uvm_analysis_imp_svr_master_A#(svr_pkg::svr_transfer#(1), hls_comp1_subsystem_monitor) svr_master_A_imp;
    uvm_analysis_imp_svr_master_B#(svr_pkg::svr_transfer#(1), hls_comp1_subsystem_monitor) svr_master_B_imp;
    uvm_analysis_imp_svr_slave_Gt#(svr_pkg::svr_transfer#(1), hls_comp1_subsystem_monitor) svr_slave_Gt_imp;
    uvm_analysis_imp_svr_slave_Eq#(svr_pkg::svr_transfer#(1), hls_comp1_subsystem_monitor) svr_slave_Eq_imp;
    uvm_analysis_imp_svr_slave_Ls#(svr_pkg::svr_transfer#(1), hls_comp1_subsystem_monitor) svr_slave_Ls_imp;

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(hls_comp1_reference_model)::get(this, "", "refm", refm))
            `uvm_fatal(this.get_full_name(), "No refm from high level")
        `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM)
        scbd = hls_comp1_scoreboard::type_id::create("scbd", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    function new (string name = "", uvm_component parent = null);
        super.new(name, parent);
        svr_master_A_imp = new("svr_master_A_imp", this);
        svr_master_B_imp = new("svr_master_B_imp", this);
        svr_slave_Gt_imp = new("svr_slave_Gt_imp", this);
        svr_slave_Eq_imp = new("svr_slave_Eq_imp", this);
        svr_slave_Ls_imp = new("svr_slave_Ls_imp", this);
    endfunction

    virtual function void write_svr_master_A(svr_transfer#(1) tr);
        refm.write_svr_master_A(tr);
        scbd.write_svr_master_A(tr);
    endfunction

    virtual function void write_svr_master_B(svr_transfer#(1) tr);
        refm.write_svr_master_B(tr);
        scbd.write_svr_master_B(tr);
    endfunction

    virtual function void write_svr_slave_Gt(svr_transfer#(1) tr);
        refm.write_svr_slave_Gt(tr);
        scbd.write_svr_slave_Gt(tr);
    endfunction

    virtual function void write_svr_slave_Eq(svr_transfer#(1) tr);
        refm.write_svr_slave_Eq(tr);
        scbd.write_svr_slave_Eq(tr);
    endfunction

    virtual function void write_svr_slave_Ls(svr_transfer#(1) tr);
        refm.write_svr_slave_Ls(tr);
        scbd.write_svr_slave_Ls(tr);
    endfunction
endclass
`endif
