`ifndef AHB_DIRECT_TEST__SV
`define AHB_DIRECT_TEST__SV
import uvm_pkg::*;
`include "uvm_macros.svh"
import ahb_vip::*;

class ahb_master_direct_sequence extends ahb_master_sequence_base;
    `uvm_object_utils(ahb_master_direct_sequence)
    extern function new(string name = "ahb_master_direct_sequence");
    extern virtual task body();
endclass

function ahb_master_direct_sequence :: new(string name = "ahb_master_direct_sequence");
    super.new(name);
endfunction

task ahb_master_direct_sequence :: body();
    ahb_master_item it;
    // simple write then read
    `uvm_do_with(it, { direction == WRITE; addr == 32'h1000; data == 32'hdeadbeef; });
    `uvm_do_with(it, { direction == READ; addr == 32'h1000; });
endtask

class ahb_direct_test extends uvm_test;
    `uvm_component_utils(ahb_direct_test)
    extern function new(string name = "ahb_direct_test", uvm_component parent = null);
    extern virtual task run_phase(uvm_phase phase);
endclass

function ahb_direct_test :: new(string name = "ahb_direct_test", uvm_component parent = null);
    super.new(name,parent);
endfunction

task ahb_direct_test :: run_phase(uvm_phase phase);
    ahb_master_direct_sequence seq;
    phase.raise_objection(this);
    seq = ahb_master_direct_sequence::type_id::create("seq");
    seq.start(null);
    #1000ns;
    phase.drop_objection(this);
endtask

`endif
