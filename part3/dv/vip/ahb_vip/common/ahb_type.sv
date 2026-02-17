`ifndef AHB_TYPE__SV
`define AHB_TYPE__SV

typedef bit [`AHB_ADDR_WIDTH-1:0]   ahb_addr_t;
typedef bit [`AHB_DATA_WIDTH-1:0]   ahb_data_t;

typedef enum bit [1:0] {AHB_IDLE=2'b00, AHB_BUSY=2'b01, AHB_NONSEQ=2'b10, AHB_SEQ=2'b11} ahb_trans_e;
typedef enum bit {READ, WRITE} ahb_direction_e;

typedef enum logic [1:0] {
    OKAY = 2'b00,
    EXOKAY = 2'b01,
    SLVERR = 2'b10,
    DECERR = 2'b11
} ahb_response_e;

`endif //AHB_TYPE__SV
