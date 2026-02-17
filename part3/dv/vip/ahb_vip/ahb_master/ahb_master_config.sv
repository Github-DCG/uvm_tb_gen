`ifndef AHB_MASTER_CONFIG__SV
`define AHB_MASTER_CONFIG__SV
class ahb_master_config extends uvm_object;
    int pready_timeout_cycles = 200;
    bit support_burst = 1;
    `uvm_object_utils_begin(ahb_master_config)
        `uvm_field_int(pready_timeout_cycles, UVM_ALL_ON)
        `uvm_field_int(support_burst, UVM_ALL_ON)
    `uvm_object_utils_end
    function new(string name = "ahb_master_config"); super.new(name); endfunction
endclass
`endif
