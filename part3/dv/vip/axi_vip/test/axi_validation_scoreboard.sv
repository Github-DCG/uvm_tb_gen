`ifndef AXI_VALIDATION_SCOREBOARD__SV
`define AXI_VALIDATION_SCOREBOARD__SV
import uvm_pkg::*;
`include "uvm_macros.svh"
import axi_env_pkg::*;

class axi_validation_scoreboard extends uvm_component;
    `uvm_component_utils(axi_validation_scoreboard)
    uvm_analysis_export #(axi_master_item) ap_export;

    protected int err_count = 0;
    protected int timeout_count = 0;

    function new(string name = "axi_validation_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        ap_export = new("ap_export", this);
    endfunction

    function void build_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "axi_validation_scoreboard build", UVM_LOW)
    endfunction

    task run_phase(uvm_phase phase);
        `uvm_info(get_type_name(), "axi_validation_scoreboard run", UVM_LOW)
    endtask

    function void write_axi_master_item(axi_master_item it);
        if (it.hresp != 2'b00) begin
            err_count++;
            `uvm_warning(get_type_name(), $sformatf("HRESP error observed addr=0x%0h data=%0h resp=%0b", it.addr, it.data, it.hresp));
        end
        if (it.status == -1) begin
            timeout_count++;
            `uvm_error(get_type_name(), $sformatf("HREADY timeout for addr=0x%0h", it.addr));
        end
    endfunction : write_axi_master_item

    function void final_phase(uvm_phase phase);
        `uvm_info(get_type_name(), $sformatf("Validation summary: HRESP_ERR=%0d, TIMEOUT=%0d", err_count, timeout_count), UVM_LOW)
    endfunction

endclass : axi_validation_scoreboard

`endif //AXI_VALIDATION_SCOREBOARD__SV
