`ifndef AHB_BASE_ITEM__SV
`define AHB_BASE_ITEM__SV
typedef enum bit {READ=0, WRITE=1} ahb_direction_e;
typedef enum bit [1:0] {AHB_IDLE=2'b00, AHB_BUSY=2'b01, AHB_NONSEQ=2'b10, AHB_SEQ=2'b11} ahb_trans_e;

class ahb_base_item extends uvm_sequence_item;
    rand bit [31:0] addr;
    rand bit [31:0] data;
    rand ahb_direction_e direction;
    rand bit [2:0] size; // bytes
    rand bit [2:0] burst; // AHB burst type
    rand int unsigned burst_len; // number of beats in burst (1 = single)
    rand int unsigned wait_ready_cycle;

    `uvm_object_utils_begin(ahb_base_item)
        `uvm_field_int(addr, UVM_ALL_ON)
        `uvm_field_int(data, UVM_ALL_ON)
        `uvm_field_enum(ahb_direction_e, direction, UVM_ALL_ON)
        `uvm_field_int(size, UVM_ALL_ON)
        `uvm_field_int(burst, UVM_ALL_ON)
        `uvm_field_int(burst_len, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "ahb_base_item");
        super.new(name);
        addr = 0; data = 0; direction = READ; size = 3'b010; burst = 3'b000; burst_len = 1; wait_ready_cycle = 0;
    endfunction
endclass
`endif
