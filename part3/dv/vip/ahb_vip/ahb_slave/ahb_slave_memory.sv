`ifndef AHB_SLAVE_MEMORY__SV
`define AHB_SLAVE_MEMORY__SV
class ahb_slave_memory;
    protected bit [31:0] val[string];

    extern function void write(input bit [31:0] addr,input bit [31:0] data);
    extern function void read(input bit [31:0] addr,output bit [31:0] data);
endclass : ahb_slave_memory

function void ahb_slave_memory :: write(input bit [31:0] addr,input bit [31:0] data);
    val[$sformatf("%0h", addr)] = data;
endfunction : write

function void ahb_slave_memory :: read(input bit [31:0] addr,output bit [31:0] data);
    string key = $sformatf("%0h", addr);
    if (val.exists(key))
        data = val[key];
    else
        data = addr; // default return
endfunction : read

`endif //AHB_SLAVE_MEMORY__SV
