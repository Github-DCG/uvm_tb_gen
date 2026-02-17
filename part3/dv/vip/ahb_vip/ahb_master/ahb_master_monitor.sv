`ifndef AHB_MASTER_MONITOR__SV
`define AHB_MASTER_MONITOR__SV
`include "ahb_master_item.sv"
`uvm_component_utils(ahb_master_monitor)
class ahb_master_monitor extends uvm_component;
    virtual ahb_master_interface vif;
    uvm_analysis_port #(ahb_master_item) ap;

    function new(string name = "ahb_master_monitor", uvm_component parent = null);
        super.new(name,parent);
        ap = new("ap", this);
    endfunction

    task run_phase(uvm_phase phase);
        ahb_master_item it;
        forever begin
            // wait for a transfer that completes (hready & non-idle)
            @(vif.pcb iff (vif.pcb.htrans !== 2'b00 && vif.pcb.hready === 1'b1));
            it = new();
            it.addr = vif.pcb.haddr;
            it.direction = ahb_direction_e'(vif.pcb.hwrite);
            it.data = vif.pcb.hrdata;
            it.hready = vif.pcb.hready;
            it.hresp = vif.pcb.hresp;
            ap.write(it);
        end
    endtask
endclass
`endif
