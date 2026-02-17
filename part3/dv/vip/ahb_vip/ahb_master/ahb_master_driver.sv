`ifndef AHB_MASTER_DRIVER__SV
`define AHB_MASTER_DRIVER__SV
`include "ahb_master_item.sv"
`uvm_component_utils(ahb_master_driver)
class ahb_master_driver extends uvm_driver #(ahb_master_item);
    virtual ahb_master_interface vif;
    ahb_master_config cfg;
    uvm_event_pool events;

    extern function new(string name = "ahb_master_driver", uvm_component parent = null);
    extern virtual function void connect_phase(uvm_phase phase);
    extern virtual task run_phase(uvm_phase phase);
    extern protected virtual task get_and_drive();
endclass

function ahb_master_driver :: new(string name = "ahb_master_driver", uvm_component parent = null);
    super.new(name,parent);
endfunction

function void ahb_master_driver :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg != null) events = cfg.events;
endfunction

task ahb_master_driver :: run_phase(uvm_phase phase);
    super.run_phase(phase);
    reset_signal();
    forever begin
        wait (vif.hreset_n);
        get_and_drive();
    end
endtask

task ahb_master_driver :: get_and_drive();
    ahb_master_item req;
    seq_item_port.get_next_item(req);
    `uvm_info(get_type_name(), $sformatf("Drive AHB item: %s", req.sprint()), UVM_MEDIUM)

    // Support burst_len beats (simple sequential handling)
    int beat;
    int cnt;
    int addr_bytes = 4; // 32-bit data
    bit timeout_flag = 0;

    for (beat = 0; beat < req.burst_len; beat++) begin
        @(vif.mcb);
        vif.mcb.haddr   <= req.addr + beat*addr_bytes;
        vif.mcb.htrans  <= ahb_trans_e'( (beat==0) ? 2'b10 : 2'b11 ); // NONSEQ then SEQ
        vif.mcb.hwrite  <= bit'(req.direction);
        vif.mcb.hsize   <= req.size;
        vif.mcb.hburst  <= req.burst;
        if (req.direction == WRITE) vif.mcb.hwdata <= req.data + beat; // simple pattern per beat

        // wait for ready for this beat
        cnt = 0;
        @(vif.mcb);
        while (vif.mcb.hready !== 1'b1) begin
            @(vif.mcb);
            cnt++;
            if (cnt > (cfg?pready_timeout_cycles:200)) begin
                req.status = -1; req.hready = 0; req.hresp = 2'b10; // timeout
                timeout_flag = 1;
                break;
            end
        end
        if (timeout_flag) begin
            // stop further beats on timeout
            break;
        end

        // sample
        if (vif.mcb.hready === 1'b1) begin
            req.hready = 1;
            req.hresp = vif.mcb.hresp;
            if (req.direction == READ) req.data = vif.mcb.hrdata; // last beat overwrite
            req.status = (req.hresp == 2'b00) ? 0 : 1;
        end
    end

    // finish transfer: drive IDLE (unless back-to-back optimization desired)
    @(vif.mcb);
    vif.mcb.htrans <= ahb_trans_e'(2'b00);
    vif.mcb.hwrite <= 1'b0;
    vif.mcb.haddr  <= '0;
    vif.mcb.hwdata <= '0;

    seq_item_port.item_done();
    if (timeout_flag) begin
        `uvm_warning(get_type_name(), $sformatf("AHB transfer timeout addr=0x%0h", req.addr));
    end
    `uvm_info(get_type_name(), "AHB drive done", UVM_LOW)
endtask

task automatic ahb_master_driver :: reset_signal();
    @(vif.mcb);
    vif.mcb.haddr  <= '0;
    vif.mcb.htrans <= ahb_trans_e'(2'b00);
    vif.mcb.hwrite <= 1'b0;
    vif.mcb.hwdata <= '0;
    vif.mcb.hsize  <= '0;
    vif.mcb.hburst <= '0;
endtask

`endif
