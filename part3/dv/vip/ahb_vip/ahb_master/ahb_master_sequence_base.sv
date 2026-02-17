`ifndef AHB_MASTER_SEQUENCE_LIB__SV
`define AHB_MASTER_SEQUENCE_LIB__SV
`include "../ahb_common_include.svh"
typedef class ahb_master_sequencer;
class ahb_master_sequence_base extends uvm_sequence #(ahb_master_item);
    `uvm_object_utils(ahb_master_sequence_base)
    `uvm_declare_p_sequencer(ahb_master_sequencer)
    virtual ahb_master_interface vif;
    ahb_master_config cfg;
    uvm_event_pool events;
    extern function new(string name = "ahb_master_sequence_base");
    extern virtual task pre_start();
endclass

function ahb_master_sequence_base :: new(string name = "ahb_master_sequence_base");
    super.new(name);
endfunction

function void ahb_master_sequence_base :: pre_start();
    // default no-op
endfunction

`endif
