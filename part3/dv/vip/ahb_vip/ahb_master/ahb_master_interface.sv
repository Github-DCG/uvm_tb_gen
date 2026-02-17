`ifndef AHB_MASTER_INTERFACE__SV
`define AHB_MASTER_INTERFACE__SV
// AHB-Lite master interface (parameterized 32-bit addr/data)
`include "../ahb_common_include.svh"
parameter int ADDR_WIDTH = 32;
parameter int DATA_WIDTH = 32;
interface ahb_master_interface();
    logic                    hclk;
    logic                    hreset_n;
    logic [ADDR_WIDTH-1:0]   haddr;
    logic [1:0]              htrans; // IDLE, BUSY, NONSEQ, SEQ
    logic                    hwrite;
    logic [2:0]              hsize;
    logic [2:0]              hburst;
    logic [DATA_WIDTH-1:0]   hwdata;
    logic [DATA_WIDTH-1:0]   hrdata;
    logic                    hready;
    logic [1:0]              hresp; // OKAY, ERROR

    // master clocking block
    clocking mcb @ (posedge hclk);
        output haddr;
        output htrans;
        output hwrite;
        output hsize;
        output hburst;
        output hwdata;
        input  hrdata;
        input  hready;
        input  hresp;
    endclocking: mcb

    // passive clocking for monitors
    clocking pcb @ (posedge hclk);
        default input #1ns output #1ns;
        input haddr;
        input htrans;
        input hwrite;
        input hsize;
        input hburst;
        input hwdata;
        input hrdata;
        input hready;
        input hresp;
    endclocking: pcb

endinterface
`endif
