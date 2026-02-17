`timescale 1ns/1ps
module ahb_vip_tb;
    // simple TB that instantiates DUT-like interface signals and runs uvm
    bit hclk;
    bit hreset_n;

    // clock
    initial begin
        hclk = 0;
        forever #5 hclk = ~hclk; // 100MHz
    end

    // reset
    initial begin
        hreset_n = 0;
        #100 hreset_n = 1;
    end

    // UVM testbench expects virtual interfaces; create simple interface instances
    // Instantiate behavioral interfaces if needed by your environment.

    initial begin
        // run UVM
        run_test();
    end
endmodule
