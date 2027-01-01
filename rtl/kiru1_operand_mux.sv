module kiru1_operand_mux
    import kiru1_pkg::*;
(
    input word_t rs1_data_i,
    input word_t rs2_data_i,
    input word_t pc_i,
    input word_t imm_i,

    input op_a_sel_t op_a_sel_i,
    input op_b_sel_t op_b_sel_i,

    output word_t op_a_o,
    output word_t op_b_o
);

    always_comb begin
        case (op_a_sel_i)
            OP_A_RS1: op_a_o = rs1_data_i;
            OP_A_PC: op_a_o = pc_i;
            OP_A_ZERO: op_a_o = '0;
            default: op_a_o = '0;
        endcase
    end

    always_comb begin
        case (op_b_sel_i)
            OP_B_RS2: op_b_o = rs2_data_i;
            OP_B_IMM: op_b_o = imm_i;
            OP_B_FOUR: op_b_o = 32'd4;
            default: op_b_o = '0;
        endcase
    end

endmodule
