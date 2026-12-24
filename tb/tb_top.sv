`timescale 1ns/1ps
module tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import kiru1_uvm_pkg::*;

    logic clk;
    kiru1_if vif (clk);

    kiru1 dut (
        .clk (clk),
        .rst (vif.rst)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        vif.rst = 1'b1;
        #20 vif.rst = 1'b0;
    end

    initial begin
        string testname;
        uvm_config_db#(virtual kiru1_if)::set(null, "*", "vif", vif);
        if (!$value$plusargs("UVM_TESTNAME=%s", testname))
            testname = "kiru1_smoke_test";
        run_test(testname);
    end

    initial begin
        #1ms;
        `uvm_fatal("TIMEOUT", "simulation timeout")
    end
endmodule
