`ifndef AHB_BASE_CONFIG__SV
`define AHB_BASE_CONFIG__SV
class ahb_base_config extends uvm_object;
    uvm_event_pool events;

    int index = -1;
    real clk_period = 10.0;
    bit coverage_enable = 0;
    uvm_active_passive_enum is_active = UVM_ACTIVE;

    `uvm_object_utils_begin(ahb_base_config)
        `uvm_field_int(index, UVM_ALL_ON)
        `uvm_field_real(clk_period, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "ahb_base_config");
        super.new(name);
    endfunction
endclass : ahb_base_config
`endif //AHB_BASE_CONFIG__SV
