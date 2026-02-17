`ifndef APB_VALIDATION_SCOREBOARD__SV
`define APB_VALIDATION_SCOREBOARD__SV
import uvm_pkg::*;
`include "uvm_macros.svh"
import apb_env_pkg::*;

class apb_validation_scoreboard extends uvm_component;
    `uvm_component_utils(apb_validation_scoreboard)
    uvm_analysis_export #(apb_master_item) ap_export;

    protected int err_count = 0;
    protected int timeout_count = 0;

    function new(string name = "apb_validation_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        ap_export = new("ap_export", this);
    endfunction

    function void build_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "apb_validation_scoreboard build", UVM_LOW)
    endfunction

    task run_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "apb_validation_scoreboard run", UVM_LOW)
    endtask

    function void write_apb_master_item(apb_master_item it);
        if (it.pslverr) begin
            err_count++;
            `uvm_warning(get_type_name(), $sformatf("PSLVERR observed addr=0x%0h data=%0h", it.addr, it.data));
        end
        if (it.status == -1) begin
            timeout_count++;
            `uvm_error(get_type_name(), $sformatf("PREady timeout for addr=0x%0h", it.addr));
        end
    endfunction : write_apb_master_item

    function void final_phase(uvm_phase phase);
        `uvm_info(get_type_name(), $sformatf("Validation summary: PSLVERR=%0d, TIMEOUT=%0d", err_count, timeout_count), UVM_LOW)
    endfunction

endclass : apb_validation_scoreboard

`endif //APB_VALIDATION_SCOREBOARD__SV
