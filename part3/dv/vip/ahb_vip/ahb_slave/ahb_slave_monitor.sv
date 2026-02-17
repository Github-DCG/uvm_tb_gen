`ifndef AHB_SLAVE_MONITOR__SV
`define AHB_SLAVE_MONITOR__SV
`include "../ahb_master/ahb_master_item.sv"
`uvm_component_utils(ahb_slave_monitor)
class ahb_slave_monitor extends uvm_component;
    virtual ahb_slave_interface vif;
    uvm_analysis_port #(ahb_master_item) ap;

    function new(string name = "ahb_slave_monitor", uvm_component parent = null);
        super.new(name,parent);
        ap = new("ap", this);
    endfunction

    task run_phase(uvm_phase phase);
        ahb_master_item it;
        forever begin
            // wait for a transfer (non-idle htrans) and hready asserted
            @(vif.scb iff (vif.scb.htrans !== 2'b00 && vif.scb.hready === 1'b1));
            it = new();
            it.addr = vif.scb.haddr;
            it.direction = ahb_direction_e'(vif.scb.hwrite);
            it.data = vif.scb.hrdata;
            it.hready = vif.scb.hready;
            it.hresp = vif.scb.hresp;
            ap.write(it);
        end
    endtask
endclass
`endif
