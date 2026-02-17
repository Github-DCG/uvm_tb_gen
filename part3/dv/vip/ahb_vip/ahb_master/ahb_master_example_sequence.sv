`ifndef AHB_MASTER_EXAMPLE_SEQUENCE__SV
`define AHB_MASTER_EXAMPLE_SEQUENCE__SV
import uvm_pkg::*;
`include "uvm_macros.svh"
`include "../ahb_common_include.svh"

class ahb_master_example_sequence extends ahb_master_sequence_base;
    `uvm_object_utils(ahb_master_example_sequence)
    function new(string name = "ahb_master_example_sequence"); super.new(name); endfunction
    virtual task body();
        ahb_master_item it;
        // Single-beat write
        it = ahb_master_item::type_id::create("it");
        it.addr = 32'h1000; it.direction = WRITE; it.data = 32'hDEADBEEF; it.burst_len = 1;
        start_item(it); finish_item(it);

        // INCR burst write of 4 beats
        it = ahb_master_item::type_id::create("it_incr");
        it.addr = 32'h2000; it.direction = WRITE; it.data = 32'hA5A50000; it.burst_len = 4; it.burst = 3'b001; // treat 001 as INCR
        start_item(it); finish_item(it);

        // WRAP burst read of 8 beats
        it = ahb_master_item::type_id::create("it_wrap");
        it.addr = 32'h3000; it.direction = READ; it.burst_len = 8; it.burst = 3'b010; // treat 010 as WRAP
        start_item(it); finish_item(it);
    endtask
endclass

`endif
