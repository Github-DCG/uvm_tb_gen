`ifndef AHB_DEFINE__SV
`define AHB_DEFINE__SV

    `ifndef AHB_MASTER_NUM
        `define AHB_MASTER_NUM 1
    `endif
    `ifndef AHB_SLAVE_NUM
        `define AHB_SLAVE_NUM 1
    `endif
    `ifndef AHB_ADDR_WIDTH
        `define AHB_ADDR_WIDTH 32
    `endif
    `ifndef AHB_DATA_WIDTH
        `define AHB_DATA_WIDTH 32
    `endif
    `ifndef AHB_HRESP_WIDTH
        `define AHB_HRESP_WIDTH 2
    `endif
    `ifndef AHB_MASTER_INPUT_TIME 
        `define AHB_MASTER_INPUT_TIME 1ns
    `endif
    `ifndef AHB_MASTER_OUTPUT_TIME 
        `define AHB_MASTER_OUTPUT_TIME 1ns
    `endif
    `ifndef AHB_SLAVE_INPUT_TIME 
        `define AHB_SLAVE_INPUT_TIME 1ns
    `endif
    `ifndef AHB_SLAVE_OUTPUT_TIME 
        `define AHB_SLAVE_OUTPUT_TIME 1ns
    `endif

`endif //AHB_DEFINE__SV
