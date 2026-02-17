`ifndef AHB_MASTER_ADAPTER__SV
`define AHB_MASTER_ADAPTER__SV
import uvm_pkg::*;
`include "ahb_master_item.sv"

class ahb_master_adapter extends uvm_reg_adapter;
    `uvm_component_utils(ahb_master_adapter)
    function new(string name = "ahb_master_adapter"); super.new(name); endfunction

    // reg2bus: map uvm_reg_bus_op to ahb_master_item
    virtual function void reg2bus(uvm_reg_bus_op rw, uvm_sequence_item bus_item);
        ahb_master_item item;
        if (!$cast(item, bus_item)) begin
            `uvm_fatal("ADP", "bus_item is not ahb_master_item")
        end
        item.addr = rw.address;
        item.data = rw.value;
        item.direction = (rw.kind == UVM_READ) ? READ : WRITE;
        item.burst_len = 1;
    endfunction

    // bus2reg: map ahb_master_item back to uvm_reg_bus_op
    virtual function void bus2reg(uvm_sequence_item bus_item, uvm_reg_bus_op rw);
        ahb_master_item item;
        if (!$cast(item, bus_item)) begin
            `uvm_fatal("ADP", "bus_item is not ahb_master_item")
        end
        rw.value = item.data;
        rw.status = (item.hresp == 2'b00) ? UVM_IS_OK : UVM_NOT_OK;
    endfunction
endclass

`endif
