`default_nettype none

module kiru1_operand_buffer
    import kiru1_pkg::*;
(
    input logic clk_i,
    input logic rst_ni,
    
    input logic update_i,
    input reg_addr_t tag_i,
    input word_t data_i,

    input reg_addr_t rs1_i,
    input reg_addr_t rs2_i,

    output logic hit_rs1_o,
    output logic hit_rs2_o,
    output word_t data_o
);

    reg_addr_t tag;
    word_t data;
    logic valid;

    always_ff @(posedge clk_i) begin
        if (!rst_ni) begin
            tag <= '0;
        end else begin
            if (update_i) begin
                tag <= tag_i;
                data <= data_i;
            end
        end
    end

    assign valid = |tag;
    assign data_o = data;
    assign hit_rs1_o = valid && (tag == rs1_i);
    assign hit_rs2_o = valid && (tag == rs2_i);

endmodule
