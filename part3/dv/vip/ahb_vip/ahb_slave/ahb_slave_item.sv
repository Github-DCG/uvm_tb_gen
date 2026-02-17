`ifndef AHB_SLAVE_ITEM__SV
`define AHB_SLAVE_ITEM__SV
`include "../common/ahb_base_item.sv"

typedef enum bit {OKAY=1'b0, ERROR=1'b1} ahb_resp_e;

class ahb_slave_item extends ahb_base_item;
    rand int unsigned wait_ready_cycle;
    rand ahb_resp_e response;

    `uvm_object_utils_begin(ahb_slave_item)
        `uvm_field_int(wait_ready_cycle, UVM_ALL_ON)
        `uvm_field_enum(ahb_resp_e, response, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "ahb_slave_item");
        super.new(name);
        wait_ready_cycle = 0;
        response = OKAY;
    endfunction
endclass : ahb_slave_item
`endif //AHB_SLAVE_ITEM__SV
