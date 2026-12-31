module kiru1_imm_gen
    import kiru1_pkg::*;
(
    input word_t instr_i,
    input imm_type_t imm_type_i,
    output word_t imm_o
);

  always_comb begin
    case (imm_type_i)
        IMM_I: imm_o = {
          {20{instr_i[31]}},
          instr_i[31:20]  
        };
        
        IMM_S: imm_o = {
            {20{instr_i[31]}},
            instr_i[31:25],
            instr_i[11:7]  
        };
        
        IMM_B: imm_o = {
            {19{instr_i[31]}},
            instr_i[31],
            instr_i[7],
            instr_i[30:25],
            instr_i[11:8],
            1'b0
        };
        
        IMM_U: imm_o = {
            instr_i[31:12],
            12'b0
        };
        
        IMM_J: imm_o = {
            {11{instr_i[31]}},
            instr_i[31],
            instr_i[19:12],
            instr_i[20],
            instr_i[30:21],
            1'b0
        };
        
        default: imm_o = '0;
    endcase
  end

endmodule
