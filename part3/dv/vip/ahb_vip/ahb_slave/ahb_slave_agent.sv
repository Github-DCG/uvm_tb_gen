`ifndef AHB_SLAVE_AGENT__SV
`define AHB_SLAVE_AGENT__SV
class ahb_slave_agent extends uvm_component;
    `uvm_component_utils(ahb_slave_agent)
    virtual ahb_slave_interface vif;
    ahb_slave_config cfg;

    ahb_slave_driver drv;
    ahb_slave_monitor mon;
    ahb_slave_sequencer sqr;
    ahb_slave_cov_monitor cov_mon;
    uvm_analysis_port #(ahb_master_item) ap;

    extern         function new(string name = "ahb_slave_agent",uvm_component parent = null);
    extern virtual function void build_phase(uvm_phase phase);
    extern virtual function void connect_phase(uvm_phase phase);
endclass : ahb_slave_agent

function ahb_slave_agent :: new(string name = "ahb_slave_agent",uvm_component parent = null);
    super.new(name,parent);
endfunction : new

function void ahb_slave_agent :: build_phase(uvm_phase phase);
    super.build_phase(phase);
    mon = ahb_slave_monitor :: type_id :: create("mon",this);
    mon.cfg = cfg;
    mon.vif = vif;

    if(cfg.is_active == UVM_ACTIVE) begin
        sqr = ahb_slave_sequencer :: type_id :: create("sqr",this);
        drv = ahb_slave_driver :: type_id :: create("drv",this);
        sqr.cfg = cfg;
        drv.cfg = cfg;
        sqr.vif = vif;
        drv.vif = vif;
    end

    if(cfg.coverage_enable) begin
        cov_mon = ahb_slave_cov_monitor :: type_id :: create("cov_mon",this);
        cov_mon.cfg = cfg;
    end
endfunction : build_phase

function void ahb_slave_agent :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    ap = mon.ap;
    if(cfg.is_active == UVM_ACTIVE) begin
        drv.seq_item_port.connect(sqr.seq_item_export);
    end
    if(cfg.coverage_enable) begin
        mon.ap.connect(cov_mon.imp);
    end
endfunction : connect_phase

`endif //AHB_SLAVE_AGENT__SV
