//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_COMP1_SCOREBOARD__SV                                                       
    `define HLS_COMP1_SCOREBOARD__SV                                                   
                                                                                               
    `define AUTOTB_TVOUT_Gt_Gt_wrapc  "../tv/rtldatafile/rtl.hls_comp1.autotvout_Gt.dat"
    `define AUTOTB_TVOUT_Eq_Eq_wrapc  "../tv/rtldatafile/rtl.hls_comp1.autotvout_Eq.dat"
    `define AUTOTB_TVOUT_Ls_Ls_wrapc  "../tv/rtldatafile/rtl.hls_comp1.autotvout_Ls.dat"
                                                                                               
    class hls_comp1_scoreboard extends uvm_component;                                        
                                                                                               
        hls_comp1_reference_model refm;                                                      
                                                                                               
        typedef integer TRANS_SIZE_QUEUE_TYPE [$];                                      
        TRANS_SIZE_QUEUE_TYPE TVOUT_transaction_size_queue;                                
        int write_file_done_Gt_Gt;                                                          
        int write_file_done_Eq_Eq;                                                          
        int write_file_done_Ls_Ls;                                                          
        int write_section_done_Gt_Gt = 0;                                                   
        int write_section_done_Eq_Eq = 0;                                                   
        int write_section_done_Ls_Ls = 0;                                                   
                                                                                           
        file_agent_pkg::apctrlnone_file_write_agent#(1) file_wr_port_Gt_Gt;
        file_agent_pkg::apctrlnone_file_write_agent#(1) file_wr_port_Eq_Eq;
        file_agent_pkg::apctrlnone_file_write_agent#(1) file_wr_port_Ls_Ls;
                                                                                               
        `uvm_component_utils_begin(hls_comp1_scoreboard)                                     
        `uvm_field_object(refm  , UVM_DEFAULT)                                                 
        `uvm_field_queue_int(TVOUT_transaction_size_queue, UVM_DEFAULT)                    
        `uvm_field_object(file_wr_port_Gt_Gt, UVM_DEFAULT)
        `uvm_field_int(write_file_done_Gt_Gt, UVM_DEFAULT)
        `uvm_field_int(write_section_done_Gt_Gt, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_Eq_Eq, UVM_DEFAULT)
        `uvm_field_int(write_file_done_Eq_Eq, UVM_DEFAULT)
        `uvm_field_int(write_section_done_Eq_Eq, UVM_DEFAULT)
        `uvm_field_object(file_wr_port_Ls_Ls, UVM_DEFAULT)
        `uvm_field_int(write_file_done_Ls_Ls, UVM_DEFAULT)
        `uvm_field_int(write_section_done_Ls_Ls, UVM_DEFAULT)
        `uvm_component_utils_end                                                               
                                                                                               
        virtual function void build_phase(uvm_phase phase);                                    
            if (!uvm_config_db #(hls_comp1_reference_model)::get(this, "", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No refm from high level")                  
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_MEDIUM) 
                                                                                               
            file_wr_port_Gt_Gt = file_agent_pkg::apctrlnone_file_write_agent#(1)::type_id::create("file_wr_port_Gt_Gt", this);
            file_wr_port_Eq_Eq = file_agent_pkg::apctrlnone_file_write_agent#(1)::type_id::create("file_wr_port_Eq_Eq", this);
            file_wr_port_Ls_Ls = file_agent_pkg::apctrlnone_file_write_agent#(1)::type_id::create("file_wr_port_Ls_Ls", this);
        endfunction                                                                            
                                                                                               
        function new (string name = "", uvm_component parent = null);                        
            super.new(name, parent);                                                           
            write_file_done_Gt_Gt = 0;                                                          
            write_file_done_Eq_Eq = 0;                                                          
            write_file_done_Ls_Ls = 0;                                                          
        endfunction                                                                            
                                                                                               
        virtual task run_phase(uvm_phase phase);                                               
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_Gt_Gt.config_file(   
                    `AUTOTB_TVOUT_Gt_Gt_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_Eq_Eq.config_file(   
                    `AUTOTB_TVOUT_Eq_Eq_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            
            create_TVOUT_transaction_size_queue_by_depth(1);
            file_wr_port_Ls_Ls.config_file(   
                    `AUTOTB_TVOUT_Ls_Ls_wrapc,
                    TVOUT_transaction_size_queue                            
                );                                                          
                                                                            

            fork                                                                               
                                                                                               
                forever begin
                    @refm.dut2tb_ap_done;
                    `uvm_info(this.get_full_name(), "receive dut2tb_ap_done and do axim dump", UVM_LOW)
                    file_wr_port_Gt_Gt.receive_ap_done();
                    file_wr_port_Eq_Eq.receive_ap_done();
                    file_wr_port_Ls_Ls.receive_ap_done();
                end                                                                            
                begin                                                                          
                    @refm.finish;                                                              
                    `uvm_info(this.get_full_name(), "receive FINISH", UVM_LOW)               
                    file_wr_port_Gt_Gt.wait_write_file_done();
                    file_wr_port_Eq_Eq.wait_write_file_done();
                    file_wr_port_Ls_Ls.wait_write_file_done();
                end                                                                            
                begin                                                                      
                    forever begin                                                              
                        wait(write_section_done_Gt_Gt && write_section_done_Eq_Eq && write_section_done_Ls_Ls);                          
                        write_section_done_Gt_Gt = 0;                                               
                        write_section_done_Eq_Eq = 0;                                               
                        write_section_done_Ls_Ls = 0;                                               
                        -> refm.allsvr_output_done;                                         
                    end                                                                        
                end                                                                        
            join                                                                               
        endtask                                                                                
                                                                                               
        virtual function void create_TVOUT_transaction_size_queue_by_depth(integer depth); 
            integer i;                                                                     
            TVOUT_transaction_size_queue.delete();                                         
            for (i = 0; i < 4; i++)                                    
                TVOUT_transaction_size_queue.push_back(depth);                             
        endfunction                                                                        
                                                                                           
        virtual function void write_svr_master_A(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port A collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_master_B(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port B collected one pkt", UVM_DEBUG);          
        endfunction
                   
        virtual function void write_svr_slave_Gt(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port Gt collected one pkt", UVM_DEBUG);          
            file_wr_port_Gt_Gt.write_TVOUT_data(tr.data[0: 0]);
            write_file_done_Gt_Gt = file_wr_port_Gt_Gt.is_write_file_done();
            write_section_done_Gt_Gt = file_wr_port_Gt_Gt.is_write_section_done();
            if(write_section_done_Gt_Gt) 
                `uvm_info("Gt rx data done", "signal name:Gt", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_Eq(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port Eq collected one pkt", UVM_DEBUG);          
            file_wr_port_Eq_Eq.write_TVOUT_data(tr.data[0: 0]);
            write_file_done_Eq_Eq = file_wr_port_Eq_Eq.is_write_file_done();
            write_section_done_Eq_Eq = file_wr_port_Eq_Eq.is_write_section_done();
            if(write_section_done_Eq_Eq) 
                `uvm_info("Eq rx data done", "signal name:Eq", UVM_MEDIUM)
        endfunction
                   
        virtual function void write_svr_slave_Ls(svr_transfer#(1) tr);
            `uvm_info(this.get_full_name(), "port Ls collected one pkt", UVM_DEBUG);          
            file_wr_port_Ls_Ls.write_TVOUT_data(tr.data[0: 0]);
            write_file_done_Ls_Ls = file_wr_port_Ls_Ls.is_write_file_done();
            write_section_done_Ls_Ls = file_wr_port_Ls_Ls.is_write_section_done();
            if(write_section_done_Ls_Ls) 
                `uvm_info("Ls rx data done", "signal name:Ls", UVM_MEDIUM)
        endfunction
                   
    endclass                                                                                   
                                                                                               
`endif                                                                                         
