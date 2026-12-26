`default_nettype none

module kiru1_regfile
    import kiru1_pkg::*;
(
    input logic clk_i,

    input reg_addr_t raddr_a_i,
    input reg_addr_t raddr_b_i,
    output word_t rdata_a_o,
    output word_t rdata_b_o,

    input logic we_i,
    input reg_addr_t waddr_i,
    input word_t wdata_i
);

    word_t mem [1:NUM_REGS-1];

    assign rdata_a_o = raddr_a_i == '0 ? '0 : mem[raddr_a_i];
    assign rdata_b_o = raddr_b_i == '0 ? '0 : mem[raddr_b_i];

    always_ff @(posedge clk_i) begin
        if (we_i && waddr_i != '0) begin
            mem[waddr_i] <= wdata_i;
        end
    end

endmodule
