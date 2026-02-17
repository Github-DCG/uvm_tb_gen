`ifndef AHB_SLAVE_SEQUENCER__SV
`define AHB_SLAVE_SEQUENCER__SV
class ahb_slave_sequencer extends uvm_sequencer #(ahb_slave_item);
    virtual ahb_slave_interface vif;
    ahb_slave_config cfg;
    uvm_event_pool events;
    `uvm_component_utils(ahb_slave_sequencer)

    extern         function new(string name = "ahb_slave_sequencer", uvm_component parent);
    extern virtual function void connect_phase(uvm_phase phase);
endclass : ahb_slave_sequencer

function ahb_slave_sequencer :: new(string name = "ahb_slave_sequencer", uvm_component parent = null);
    super.new(name,parent);
endfunction : new

function void ahb_slave_sequencer :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    this.events = cfg.events;
endfunction : connect_phase
`endif //AHB_SLAVE_SEQUENCER__SV
