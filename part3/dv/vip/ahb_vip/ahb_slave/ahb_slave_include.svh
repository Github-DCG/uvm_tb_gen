// AHB slave include
`ifndef AHB_SLAVE_INCLUDE__SV
`define AHB_SLAVE_INCLUDE__SV
    `include "ahb_slave_memory.sv"
    `include "ahb_slave_config.sv"
    `include "ahb_slave_item.sv"
    `include "ahb_slave_sequence_base.sv"
    `include "ahb_slave_sequencer.sv"
    `include "ahb_slave_driver.sv"
    `include "ahb_slave_monitor.sv"
    `include "ahb_slave_cov_monitor.sv"
    `include "ahb_slave_agent.sv"
`endif //AHB_SLAVE_INCLUDE__SV
