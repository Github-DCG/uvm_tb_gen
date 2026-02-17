`ifndef AHB_MASTER_ITEM__SV
`define AHB_MASTER_ITEM__SV
`include "../common/ahb_base_item.sv"

class ahb_master_item extends ahb_base_item;
    // response/status fields
    bit hready; // sampled
    bit [1:0] hresp;
    int status; // 0 OK, 1 ERROR, -1 TIMEOUT

    `uvm_object_utils_begin(ahb_master_item)
    `uvm_object_utils_end

    function new(string name = "ahb_master_item");
        super.new(name);
        hready = 1; hresp = 2'b00; status = 0;
    endfunction
endclass
`endif
