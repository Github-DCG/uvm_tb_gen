`ifndef AHB_SLAVE_INTERFACE__SV
`define AHB_SLAVE_INTERFACE__SV
parameter int ADDR_WIDTH = 32;
parameter int DATA_WIDTH = 32;
interface ahb_slave_interface();
    logic                    hclk;
    logic                    hreset_n;
    logic [ADDR_WIDTH-1:0]   haddr;
    logic [1:0]              htrans;
    logic                    hwrite;
    logic [2:0]              hsize;
    logic [2:0]              hburst;
    logic [DATA_WIDTH-1:0]   hwdata;
    logic [DATA_WIDTH-1:0]   hrdata;
    logic                    hready;
    logic [1:0]              hresp;

    clocking scb @ (posedge hclk);
        input  haddr;
        input  htrans;
        input  hwrite;
        input  hsize;
        input  hburst;
        input  hwdata;
        output hrdata;
        output hready;
        output hresp;
    endclocking
endinterface
`endif
