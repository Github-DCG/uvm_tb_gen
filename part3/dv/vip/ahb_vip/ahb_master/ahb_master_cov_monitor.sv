`ifndef AHB_MASTER_COV_MONITOR__SV
`define AHB_MASTER_COV_MONITOR__SV
`uvm_analysis_imp_decl(_ahb_master_cov_mon)
class ahb_master_cov_monitor extends uvm_component;
    ahb_master_config cfg;
    uvm_event_pool events;
    ahb_master_item cov_item;
    uvm_analysis_imp_ahb_master_cov_mon #(ahb_master_item,ahb_master_cov_monitor) imp;
    `uvm_component_utils(ahb_master_cov_monitor)

    covergroup ahb_master_cov;
        option.per_instance = 1;
        AHB_DATA: coverpoint  cov_item.data;
        AHB_ADDR: coverpoint  cov_item.addr;
    endgroup
    extern         function new(string name = "ahb_master_cov_monitor",uvm_component parent = null);
    extern virtual function void connect_phase(uvm_phase phase);
    extern virtual function void write_ahb_master_cov_mon(ahb_master_item item);
endclass : ahb_master_cov_monitor

function ahb_master_cov_monitor :: new(string name = "ahb_master_cov_monitor",uvm_component parent = null);
    super.new(name,parent);
    ahb_master_cov = new();
    imp= new("imp",this);
endfunction : new

function void ahb_master_cov_monitor :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    this.events = cfg.events;
endfunction : connect_phase

function void ahb_master_cov_monitor :: write_ahb_master_cov_mon(ahb_master_item item);
    cov_item = new item;
    ahb_master_cov.sample();
endfunction : write_ahb_master_cov_mon
`endif //AHB_MASTER_COV_MONITOR__SV
