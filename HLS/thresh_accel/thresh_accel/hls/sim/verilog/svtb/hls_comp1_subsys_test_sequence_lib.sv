//==============================================================
//Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
//Tool Version Limit: 2026.06
//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//
//==============================================================
`ifndef HLS_COMP1_SUBSYS_TEST_SEQUENCE_LIB__SV                                              
    `define HLS_COMP1_SUBSYS_TEST_SEQUENCE_LIB__SV                                          
                                                                                                    
    `define AUTOTB_TVIN_A_A  "../tv/cdatafile/c.hls_comp1.autotvin_A.dat" 
    `define AUTOTB_TVIN_B_B  "../tv/cdatafile/c.hls_comp1.autotvin_B.dat" 
                                                                                                    
    `include "uvm_macros.svh"                                                                     
                                                                                                    
    // Delay kinds used in this test sequence                                                       
    typedef enum int {                                                                              
        TB_DELAY_NONE,                                                                              
        DELAY_DIRECTIO_BEFORE_FORCE,  // delay before force used in directio on s_axilite           
        DELAY_MAXI                    // delay for m_axi to make sure mem incr_rd_page_idx is called first
    } tb_delay_e;                                                                                   
                                                                                                    
    // Delay application task                                                                       
    task automatic tb_apply_delay(tb_delay_e kind);                                                 
        case (kind)                                                                                 
            TB_DELAY_NONE:                     ;         // no delay                                
            DELAY_DIRECTIO_BEFORE_FORCE: #0.001;                                                    
            DELAY_MAXI:                  #0.001;                                                    
            default:                           ;                                                    
        endcase                                                                                     
    endtask                                                                                         
                                                                                                    
    class hls_comp1_subsys_test_sequence_lib extends uvm_sequence;                                
                                                                                                    
        function new (string name = "hls_comp1_subsys_test_sequence_lib");                      
            super.new(name);                                                                        
            `uvm_info(this.get_full_name(), "new is called", UVM_LOW)                             
        endfunction                                                                                 
                                                                                                    
        `uvm_object_utils(hls_comp1_subsys_test_sequence_lib)                                     
        `uvm_declare_p_sequencer(hls_comp1_virtual_sequencer)                                     
                                                                                                    
        virtual task body();                                                                        
            uvm_phase starting_phase;                                                               
            virtual interface misc_interface misc_if;                                               
            hls_comp1_reference_model refm;                                                       
                                                                                                    
            string file_queue_A [$];                                                         
            integer bitwidth_queue_A [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(1) svr_port_A_seq;            
            svr_pkg::svr_random_sequence#(1) svr_port_random_port_A_seq;

            string file_queue_B [$];                                                         
            integer bitwidth_queue_B [$];                                                    
                                                                                                               
            svr_pkg::svr_master_sequence#(1) svr_port_B_seq;            
            svr_pkg::svr_random_sequence#(1) svr_port_random_port_B_seq;

            svr_pkg::svr_slave_sequence #(1) svr_port_Gt_seq;            

            svr_pkg::svr_slave_sequence #(1) svr_port_Eq_seq;            

            svr_pkg::svr_slave_sequence #(1) svr_port_Ls_seq;            


            if (!uvm_config_db#(hls_comp1_reference_model)::get(p_sequencer,"", "refm", refm))
                `uvm_fatal(this.get_full_name(), "No reference model")
            `uvm_info(this.get_full_name(), "get reference model by uvm_config_db", UVM_LOW)

            `uvm_info(this.get_full_name(), "body is called", UVM_LOW)
            starting_phase = this.get_starting_phase();
            if (starting_phase != null) begin
                `uvm_info(this.get_full_name(), "starting_phase not null", UVM_LOW)
                starting_phase.raise_objection(this);
            end
            else
                `uvm_info(this.get_full_name(), "starting_phase null" , UVM_LOW)

            misc_if = refm.misc_if;


            //phase_done.set_drain_time(this, 0ns);
            wait(refm.misc_if.reset === 0);
            ->refm.misc_if.initialed_evt;

            fork
                begin
                    fork
                        begin
                            string keystr_delay;
                            file_queue_A.push_back(`AUTOTB_TVIN_A_A);
                            bitwidth_queue_A.push_back(1);

                            `uvm_create_on(svr_port_A_seq, p_sequencer.svr_port_A_sqr);
                            svr_port_A_seq.misc_if = refm.misc_if;
                            svr_port_A_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_A_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_A_seq.finish   = refm.finish;
                            svr_port_A_seq.file_rd.config_file(file_queue_A, bitwidth_queue_A);
                            if( refm.hls_comp1_cfg.port_A_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_A_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_A_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            file_queue_B.push_back(`AUTOTB_TVIN_B_B);
                            bitwidth_queue_B.push_back(1);

                            `uvm_create_on(svr_port_B_seq, p_sequencer.svr_port_B_sqr);
                            svr_port_B_seq.misc_if = refm.misc_if;
                            svr_port_B_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_B_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_B_seq.finish   = refm.finish;
                            svr_port_B_seq.file_rd.config_file(file_queue_B, bitwidth_queue_B);
                            if( refm.hls_comp1_cfg.port_B_cfg.prt_type == AP_VLD ) wait(refm.misc_if.tb2dut_ap_start === 1'b1);
                            svr_port_B_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_B_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_Gt_seq, p_sequencer.svr_port_Gt_sqr);
                            svr_port_Gt_seq.misc_if = refm.misc_if;
                            svr_port_Gt_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_Gt_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_Gt_seq.finish   = refm.finish;
                            svr_port_Gt_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_Gt_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_Eq_seq, p_sequencer.svr_port_Eq_sqr);
                            svr_port_Eq_seq.misc_if = refm.misc_if;
                            svr_port_Eq_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_Eq_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_Eq_seq.finish   = refm.finish;
                            svr_port_Eq_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_Eq_seq);     
                        end                                               
                        begin
                            string keystr_delay;
                            `uvm_create_on(svr_port_Ls_seq, p_sequencer.svr_port_Ls_sqr);
                            svr_port_Ls_seq.misc_if = refm.misc_if;
                            svr_port_Ls_seq.ap_done  = refm.ap_done_for_nexttrans ;
                            svr_port_Ls_seq.ap_ready = refm.ap_ready_for_nexttrans;
                            svr_port_Ls_seq.finish   = refm.finish;
                            svr_port_Ls_seq.isusr_delay = svr_pkg::NO_DELAY;
                            `uvm_send(svr_port_Ls_seq);     
                        end                                               
                        begin
                            wait(svr_port_A_seq&&svr_port_B_seq);
                            forever begin
                                wait(svr_port_A_seq.one_sect_read&&svr_port_B_seq.one_sect_read);
                                svr_port_A_seq.one_sect_read = 0;
                                svr_port_B_seq.one_sect_read = 0;
                                -> refm.allsvr_input_done;
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<4; j++) begin
                                #0; refm.misc_if.tb2dut_ap_start = 1;
                                fork
                                    begin
                                        @(refm.dut2tb_ap_done);
                                    end
                                    begin
                                        @(refm.dut2tb_ap_ready);
                                        #0; refm.misc_if.tb2dut_ap_start = 0;
                                    end
                                join
                            end
                        end
                        begin
                            int delay;
                            for(int j=0; j<4; j=j+refm.ap_done_cnt) begin
                                @refm.dut2tb_ap_done;
                                #0; refm.misc_if.tb2dut_ap_continue = 0;
                            end
                        end
                    join
                end

                begin
                    for(int j=0; j<4; j=j+refm.ap_done_cnt) @refm.ap_done_for_nexttrans;
                    `uvm_info(this.get_full_name(), "autotb finished", UVM_LOW)
                    -> refm.finish;
                    refm.misc_if.finished = 1;
                    @(posedge refm.misc_if.clock);
                    refm.misc_if.finished = 0;
                    @(posedge refm.misc_if.clock);
                    -> refm.misc_if.finished_evt;
                end
            join_any
            repeat(5) @(posedge refm.misc_if.clock); //5 cycles delay for finish stuff. 5 is haphazard value

            p_sequencer.svr_port_A_sqr.stop_sequences();
            p_sequencer.svr_port_B_sqr.stop_sequences();
            p_sequencer.svr_port_Gt_sqr.stop_sequences();
            p_sequencer.svr_port_Eq_sqr.stop_sequences();
            p_sequencer.svr_port_Ls_sqr.stop_sequences();
            disable fork;
                                                                                                    
            starting_phase.drop_objection(this);                                                    
                                                                                                    
        endtask                                                                                     
    endclass                                                                                        
                                                                                                    
`endif                                                                                              
