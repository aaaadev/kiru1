package kiru1_uvm_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    localparam int unsigned XLEN = 32;

    `include "kiru1_item.sv"
    `include "kiru1_driver.sv"
    `include "kiru1_monitor.sv"
    `include "kiru1_agent.sv"
    `include "kiru1_scoreboard.sv"
    `include "kiru1_env.sv"
    `include "kiru1_seq.sv"
    `include "kiru1_tests.sv"
endpackage
