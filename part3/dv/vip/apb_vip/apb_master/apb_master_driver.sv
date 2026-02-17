//----------------------------------------------------------------------------------
// This code is copyrighted by BrentWang and cannot be used for commercial purposes
// The github address:https://github.com/brentwang-lab/uvm_tb_gen                   
// You can refer to the book <UVM Experiment Guide> for learning, this is on this github
// If you have any questions, please contact email:brent_wang@foxmail.com          
//----------------------------------------------------------------------------------
//                                                                                  
// Author  : BrentWang                                                              
// Project : UVM study                                                              
// Date    : Sat Jan 26 06:05:52 WAT 2022                                           
//----------------------------------------------------------------------------------
//                                                                                  
// Description:                                                                     
//     File for apb_master_driver.sv                                                       
//----------------------------------------------------------------------------------
`ifndef APB_MASTER_DRIVER__SV
`define APB_MASTER_DRIVER__SV
class apb_master_driver extends uvm_driver #(apb_master_item);
    `uvm_component_utils(apb_master_driver)
    virtual apb_master_interface vif;
    apb_master_config cfg;
    uvm_event_pool events;
    protected process processes[string];
    protected apb_master_item req;

    extern                   function new(string name = "apb_master_driver",uvm_component parent = null);
    extern           virtual function void connect_phase(uvm_phase phase);
    extern           virtual task run_phase(uvm_phase phase); 
    extern protected virtual task get_and_drive();
    extern protected virtual task reset_signal();
    extern protected virtual task wait_reset();
endclass : apb_master_driver

function apb_master_driver :: new(string name = "apb_master_driver",uvm_component parent = null);
    super.new(name,parent);
endfunction : new

function void apb_master_driver :: connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    events = cfg.events;
endfunction : connect_phase

task apb_master_driver :: run_phase(uvm_phase phase);
    process proc_drive;
    super.run_phase(phase);
    `uvm_info(get_type_name(),"Starting task run_phase...", UVM_HIGH)
    reset_signal();
    forever
    begin
        fork
            forever
            begin
                wait(vif.preset_n);
                proc_drive = process::self();
                processes["proc_drive"] = proc_drive;
                get_and_drive();
            end
            wait_reset();
        join_any
        disable fork;
    end
    `uvm_info(get_type_name(),"Finish task run_phase...", UVM_HIGH)
endtask : run_phase

task apb_master_driver :: get_and_drive();
    uvm_event get_req_evt = events.get($sformatf("%s_get_req_evt", cfg.get_name()));
    int loop_cnt;
    int timeout_cycles;
    bit support_b2b;
    `uvm_info(get_type_name(),"Starting task get_and_drive...", UVM_HIGH)

    // 获取下一个事务
    seq_item_port.get_next_item(req);
    `uvm_info(get_type_name(), $sformatf("Get transaction:%0s", req.sprint()), UVM_HIGH)
    get_req_evt.trigger();

    // 配置项保护
    if (cfg == null) begin
        timeout_cycles = 100;
        support_b2b = 1;
    end else begin
        timeout_cycles = cfg.pready_timeout_cycles;
        support_b2b = cfg.support_back_to_back;
    end

    // Setup phase (penable == 0)
    @(vif.mcb);
    vif.mcb.paddr    <= req.addr;
    vif.mcb.pwrite   <= bit'(req.direction);
    vif.mcb.psel     <= 1'b1;
    if (req.direction == WRITE)
        vif.mcb.pwdata   <= req.data;

    // Next clock: move to access phase
    @(vif.mcb);
    vif.mcb.penable  <= 1'b1;

    // Access phase: 立即开始检测 pready/pslverr
    loop_cnt = 0;
    req.pslverr = 0;
    req.status = 0;
    req.err_str = "";
    while (vif.mcb.pready !== 1'b1) begin
        // 若观察到 PSLVERR，可记录但仍等待 PREady 为 1 完成传输
        if (vif.mcb.pslverr === 1'b1) begin
            req.pslverr = 1;
            req.status = 1; // error
            req.err_str = "PSLVERR asserted by slave";
            `uvm_warning(get_type_name(), $sformatf("PSLVERR observed for addr=0x%0h at time %0t", req.addr, $time));
        end
        @(vif.mcb);
        loop_cnt++;
        if (loop_cnt >= timeout_cycles) begin
            req.status = -1; // timeout
            req.err_str = $sformatf("PREady timeout after %0d cycles", timeout_cycles);
            `uvm_error(get_type_name(), $sformatf("PREady timeout for addr=0x%0h", req.addr));
            break;
        end
    end

    // 当 pready==1 或超时后读取数据/状态
    if (req.direction == READ) begin
        req.data = vif.mcb.prdata;
    end
    // 记录最后一次 pslverr（若尚未记录）
    if (req.pslverr == 0 && vif.mcb.pslverr === 1'b1) begin
        req.pslverr = 1;
        req.status = 1;
        req.err_str = "PSLVERR asserted by slave";
    end

    // 结束 access：将 penable 拉低（进入 setup/idle）
    @(vif.mcb);
    vif.mcb.penable  <= 1'b0;

    // 根据是否支持 back-to-back 决定是否清除 psel/数据
    if (!support_b2b) begin
        vif.mcb.psel     <= 1'b0;
        vif.mcb.pwrite   <= 1'b0;
        vif.mcb.paddr    <= 'h0;
        vif.mcb.pwdata   <= 'h0;
    end

    // 完成事务并返回给 sequencer
    seq_item_port.item_done();
    get_req_evt.reset();
    `uvm_info(get_type_name(),"Finish task get_and_drive...", UVM_HIGH)
endtask : get_and_drive

task apb_master_driver :: reset_signal();
    vif.mcb.paddr   <= 'h0;
    vif.mcb.penable <= 'h0;
    vif.mcb.pwrite  <= 'h0;
    vif.mcb.pwdata  <= 'h0;
    vif.mcb.psel    <= 'h0;
    @(vif.mcb);
endtask : reset_signal

task apb_master_driver :: wait_reset();
    uvm_event get_req_evt = events.get($sformatf("%s_get_req_evt", cfg.get_name()));
    `uvm_info(get_type_name(),"Starting task wait_reset...", UVM_HIGH)
    forever begin
        @(negedge vif.preset_n);
        `uvm_warning("wait reset",$sformatf("Reset signal is asserted in time %t",$time));
        if(get_req_evt.is_on())
        begin
            seq_item_port.item_done();
        end
        foreach (processes[i])
            processes[i].kill();
        reset_signal();
        break;
    end
    `uvm_info(get_type_name(),"Finish task wait_reset...", UVM_HIGH)
endtask : wait_reset

`endif //APB_MASTER_DRIVER__SV
