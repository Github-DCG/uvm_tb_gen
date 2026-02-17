`ifndef AHB_MASTER_SCOREBOARD__SV
`define AHB_MASTER_SCOREBOARD__SV
`include "ahb_master_item.sv"
`uvm_component_utils(ahb_master_scoreboard)
class ahb_master_scoreboard extends uvm_component;
    uvm_analysis_imp #(ahb_master_item, ahb_master_scoreboard) imp;
    int total;
    int errors;

    function new(string name = "ahb_master_scoreboard", uvm_component parent = null);
        super.new(name,parent);
        imp = new("imp", this);
        total = 0; errors = 0;
    endfunction

    function void write(ahb_master_item t);
        total++;
        if (t.hresp !== 2'b00) begin
            errors++;
            `uvm_error(get_type_name(), $sformatf("AHB trans error addr=0x%0h resp=%0b", t.addr, t.hresp))
        end
    endfunction

    function void report();
        `uvm_info(get_type_name(), $sformatf("Scoreboard: total=%0d errors=%0d", total, errors), UVM_LOW)
    endfunction
    // final phase hook
    function void final_phase(uvm_phase phase);
        report();
    endfunction
endclass
`endif
