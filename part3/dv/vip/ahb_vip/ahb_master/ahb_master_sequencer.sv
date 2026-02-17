`ifndef AHB_MASTER_SEQUENCER__SV
`define AHB_MASTER_SEQUENCER__SV
class ahb_master_sequencer extends uvm_sequencer #(ahb_master_item);
    virtual ahb_master_interface vif;
    ahb_master_config cfg;
    uvm_event_pool events;
    `uvm_component_utils(ahb_master_sequencer)

    extern         function new(string name = "ahb_master_sequencer", uvm_component parent);
    extern virtual function void connect_phase(uvm_phase phase);
endclass : ahb_master_sequencer

function ahb_master_sequencer :: new(string name = "ahb_master_sequencer", uvm_component parent = null);
    super.new(name,parent);
endfunction : new

function void ahb_master_sequencer :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    this.events = cfg.events;
endfunction : connect_phase
`endif //AHB_MASTER_SEQUENCER__SV
