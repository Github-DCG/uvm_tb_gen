`ifndef AHB_MASTER_AGENT__SV
`define AHB_MASTER_AGENT__SV
`include "ahb_master_interface.sv"
`include "ahb_master_driver.sv"
`include "ahb_master_sequence_base.sv"

class ahb_master_agent extends uvm_component;
    `uvm_component_utils(ahb_master_agent)
    virtual ahb_master_interface vif;
    ahb_master_config cfg;
    ahb_master_driver drv;
    ahb_master_sequencer sqr;
    ahb_master_monitor mon;
    ahb_master_scoreboard sb;

    function new(string name = "ahb_master_agent", uvm_component parent = null);
        super.new(name,parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        drv = ahb_master_driver::type_id::create("drv", this);
        sqr = ahb_master_sequencer::type_id::create("sqr", this);
        mon = ahb_master_monitor::type_id::create("mon", this);
        sb  = ahb_master_scoreboard::type_id::create("sb", this);
        // optional coverage monitor
        if (cfg != null && cfg.coverage_enable) begin
            ahb_master_cov_monitor cov_mon;
            cov_mon = ahb_master_cov_monitor::type_id::create("cov_mon", this);
            cov_mon.cfg = cfg;
        end
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        drv.vif = vif;
        mon.vif = vif;
        // connect monitor to scoreboard
        mon.ap.connect(sb.imp);
        // connect coverage monitor if present
        if (cfg != null && cfg.coverage_enable) begin
            mon.ap.connect(cov_mon.imp);
        end
        sqr.default_seq = null;
    endfunction
endclass

`endif
