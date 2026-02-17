`ifndef AHB_SLAVE_DRIVER__SV
`define AHB_SLAVE_DRIVER__SV
`include "../ahb_master/ahb_master_item.sv"
`uvm_component_utils(ahb_slave_driver)
class ahb_slave_driver extends uvm_driver #(ahb_master_item);
    virtual ahb_slave_interface vif;
    protected ahb_slave_memory m_mem;

    extern function new(string name = "ahb_slave_driver", uvm_component parent = null);
    extern virtual task run_phase(uvm_phase phase);
    extern protected virtual task get_and_drive();
    extern protected function void init_mem();
endclass

function ahb_slave_driver :: new(string name = "ahb_slave_driver", uvm_component parent = null);
    super.new(name,parent);
endfunction

task ahb_slave_driver :: run_phase(uvm_phase phase);
    super.run_phase(phase);
    init_mem();
    forever begin
        get_and_drive();
    end
endtask

task ahb_slave_driver :: get_and_drive();
    ahb_master_item req;
    // wait for transfer begin (non-idle trans)
    @(vif.scb iff (vif.scb.htrans !== 2'b00 && vif.scb.htrans !== 2'b01));
    // drive not ready initially
    vif.scb.hready <= 1'b0;
    // capture control
    req.addr = vif.scb.haddr;
    req.direction = ahb_direction_e'(vif.scb.hwrite);
    // wait cycles then assert ready and response together
    repeat(req.wait_ready_cycle) @(posedge vif.hclk);
    // decide response (use req.response field if set)
    bit err = (req.response == ERROR);
    vif.scb.hresp <= err ? 2'b10 : 2'b00;
    vif.scb.hready <= 1'b1;
    @(posedge vif.hclk);
    if (req.direction == WRITE) begin
        req.data = vif.scb.hwdata;
        // write to memory (if present)
        // m_mem.write(req.addr, req.data);
    end else begin
        // read from memory
        vif.scb.hrdata <= 32'hA5A5A5A5; // simple data
        req.data = vif.scb.hrdata;
    end
    // hold response one cycle then clear
    @(posedge vif.hclk);
    vif.scb.hresp <= 2'b00;
    vif.scb.hready <= 1'b0;
    seq_item_port.item_done();
endtask

function void ahb_slave_driver :: init_mem();
    // placeholder: no external mem configured
endfunction

`endif
