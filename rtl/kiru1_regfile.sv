`default_nettype none

module kiru1_regfile
    import kiru1_pkg::*;
(
    input logic clk_i,

    input reg_addr_t raddr_i,
    output word_t rdata_o,

    input logic we_i,
    input reg_addr_t waddr_i,
    input word_t wdata_i
);

    word_t mem [1:NUM_REGS-1];

    assign rdata_o = raddr_i == '0 ? '0 : mem[raddr_i];

    always_ff @(posedge clk_i) begin
        if (we_i && waddr_i != '0) begin
            mem[waddr_i] <= wdata_i;
        end
    end

endmodule
