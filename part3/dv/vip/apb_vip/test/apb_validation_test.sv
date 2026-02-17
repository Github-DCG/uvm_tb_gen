`ifndef APB_VALIDATION_TEST__SV
`define APB_VALIDATION_TEST__SV
import uvm_pkg::*;
`include "uvm_macros.svh"
import apb_env_pkg::*;

class apb_validation_master_sequence extends apb_master_sequence_base;
    `uvm_object_utils(apb_validation_master_sequence)
    extern function new(string name = "apb_validation_master_sequence");
    extern virtual task body();
endclass

function apb_validation_master_sequence :: new(string name = "apb_validation_master_sequence");
    super.new(name);
endfunction : new

task apb_validation_master_sequence :: body();
    apb_master_item item;
    // Scenario 1: quick PREady
    `uvm_do_with(item, { direction == WRITE; addr == 32'h2000; data == 32'habcd; });
    // Scenario 2: delayed PREady
    `uvm_do_with(item, { direction == WRITE; addr == 32'h2001; data == 32'h1111; });
    // Scenario 3: PSLVERR
    `uvm_do_with(item, { direction == READ;  addr == 32'h2002; });
    // Scenario 4: back-to-back two writes
    `uvm_do_with(item, { direction == WRITE; addr == 32'h2003; data == 32'haaaa; });
    `uvm_do_with(item, { direction == WRITE; addr == 32'h2004; data == 32'h5555; });
endtask : body

class apb_validation_slave_sequence extends apb_slave_sequence_base;
    `uvm_object_utils(apb_validation_slave_sequence)
    extern function new(string name = "apb_validation_slave_sequence");
    extern virtual task body();
endclass

function apb_validation_slave_sequence :: new(string name = "apb_validation_slave_sequence");
    super.new(name);
endfunction : new

task apb_validation_slave_sequence :: body();
    apb_slave_item item;
    // For master addr 0x2000 : quick PREady, OKAY
    `uvm_do_with(item, { addr == 32'h2000; wait_ready_cycle == 0; response == OKAY; });
    // For master addr 0x2001 : delayed PREady, OKAY
    `uvm_do_with(item, { addr == 32'h2001; wait_ready_cycle == 3; response == OKAY; });
    // For master addr 0x2002 : immediate PREady but PSLVERR
    `uvm_do_with(item, { addr == 32'h2002; wait_ready_cycle == 0; response == ERROR; });
    // For back-to-back: two immediate OKAY responses
    `uvm_do_with(item, { addr == 32'h2003; wait_ready_cycle == 0; response == OKAY; });
    `uvm_do_with(item, { addr == 32'h2004; wait_ready_cycle == 0; response == OKAY; });
endtask : body

class apb_validation_virtual_sequence extends apb_virtual_sequence;
    `uvm_object_utils(apb_validation_virtual_sequence)
    extern function new(string name = "apb_validation_virtual_sequence");
    extern virtual task body();
endclass

function apb_validation_virtual_sequence :: new(string name = "apb_validation_virtual_sequence");
    super.new(name);
endfunction : new

task apb_validation_virtual_sequence :: body();
    apb_validation_master_sequence mst_seq;
    apb_validation_slave_sequence  slv_seq;
    mst_seq = apb_validation_master_sequence::type_id::create("mst_seq");
    slv_seq = apb_validation_slave_sequence::type_id::create("slv_seq");
    fork
        mst_seq.start(p_sequencer.mst_sqr[0]);
        slv_seq.start(p_sequencer.slv_sqr[0]);
    join_any
endtask : body

class apb_validation_test extends apb_base_test;
    `uvm_component_utils(apb_validation_test)
    extern function new(string name = "apb_validation_test", uvm_component parent = null);
    extern function void build_phase(uvm_phase phase);
    extern virtual task run_phase(uvm_phase phase);
endclass

function apb_validation_test :: new(string name = "apb_validation_test", uvm_component parent = null);
    super.new(name,parent);
endfunction : new

function void apb_validation_test :: build_phase(uvm_phase phase);
    super.build_phase(phase);
    // create and connect validation scoreboard to master's analysis port
    apb_validation_scoreboard scb;
    scb = apb_validation_scoreboard::type_id::create("validation_scb", this);
    if (env.mst_ap.size() > 0) begin
        env.mst_ap[0].connect(scb.ap_export);
    end
endfunction : build_phase

task apb_validation_test :: run_phase(uvm_phase phase);
    apb_validation_virtual_sequence vseq;
    vseq = apb_validation_virtual_sequence::type_id::create("vseq");
    phase.raise_objection(this);
    vseq.start(vsqr);
    // allow sequences to complete
    #2000ns;
    phase.drop_objection(this);
endtask : run_phase

`endif //APB_VALIDATION_TEST__SV
