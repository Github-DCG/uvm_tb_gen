`ifndef AHB_SLAVE_CONFIG__SV
`define AHB_SLAVE_CONFIG__SV
class ahb_slave_config extends uvm_object;
    bit coverage_enable = 1;
    bit is_active = UVM_ACTIVE;
    `uvm_object_utils_begin(ahb_slave_config)
        `uvm_field_int(coverage_enable, UVM_ALL_ON)
        `uvm_field_int(is_active, UVM_ALL_ON)
    `uvm_object_utils_end
    function new(string name = "ahb_slave_config"); super.new(name); endfunction
endclass
`endif //AHB_SLAVE_CONFIG__SV
