module kiru1_decoder
  import kiru1_pkg::*;
(
    input logic [31:0] instr_i,

    output logic [3:0] rs1_o,
    output logic [3:0] rs2_o,
    output logic [3:0] rd_o,

    output decode_ctrl_t ctrl_o
);
  opcode_t    opcode;
  logic [2:0] funct3;
  logic [6:0] funct7;

  assign opcode = opcode_t'(instr_i[6:0]);
  assign funct3 = instr_i[14:12];
  assign funct7 = instr_i[31:25];

  assign rs1_o  = instr_i[18:15];
  assign rs2_o  = instr_i[23:20];
  assign rd_o   = instr_i[10:7];

  always_comb begin
    ctrl_o = '0;

    unique case (opcode)
      OP_LOAD, OP_STORE: begin
        ctrl_o.rs1_re   = 1'b1;
        ctrl_o.alu_op   = ALU_ADD;
        ctrl_o.op_a_sel = OP_A_RS1;
        ctrl_o.op_b_sel = OP_B_IMM;

        ctrl_o.mem_req  = 1'b1;
        ctrl_o.mem_size = mem_size_t'(funct3[1:0]);

        if (opcode == OP_LOAD) begin
          ctrl_o.rd_we        = 1'b1;
          ctrl_o.imm_type     = IMM_I;
          ctrl_o.wb_sel       = WB_MEM;
          ctrl_o.mem_unsigned = funct3[2];

          if (funct3 inside {3'b011, 3'b110, 3'b111}) ctrl_o.illegal = 1'b1;
        end else begin
          ctrl_o.rs2_re   = 1'b1;
          ctrl_o.imm_type = IMM_S;
          ctrl_o.mem_we   = 1'b1;

          if (funct3 > 3'b010) ctrl_o.illegal = 1'b1;
        end
      end
      OP_IMM, OP_REG: begin
        ctrl_o.rs1_re   = 1'b1;
        ctrl_o.rs2_re   = (opcode == OP_REG);
        ctrl_o.rd_we    = 1'b1;

        ctrl_o.op_a_sel = OP_A_RS1;
        ctrl_o.op_b_sel = (opcode == OP_REG)
                    ? OP_B_RS2 : OP_B_IMM;

        ctrl_o.imm_type = IMM_I;
        ctrl_o.wb_sel   = WB_ALU;

        unique case (funct3)
          3'b000: begin
            if (opcode == OP_REG && instr_i[30]) ctrl_o.alu_op = ALU_SUB;
            else ctrl_o.alu_op = ALU_ADD;
          end

          3'b001: ctrl_o.alu_op = ALU_SLL;
          3'b010: ctrl_o.alu_op = ALU_SLT;
          3'b011: ctrl_o.alu_op = ALU_SLTU;
          3'b100: ctrl_o.alu_op = ALU_XOR;

          3'b101: begin
            ctrl_o.alu_op = instr_i[30] ? ALU_SRA : ALU_SRL;
          end

          3'b110: ctrl_o.alu_op = ALU_OR;
          3'b111: ctrl_o.alu_op = ALU_AND;

          default: ctrl_o.illegal = 1'b1;
        endcase

        if (opcode == OP_REG) begin
          if (funct7 == 7'b0100000) begin
            if (!(funct3 inside {3'b000, 3'b101})) ctrl_o.illegal = 1'b1;
          end else if (funct7 != 7'b0000000) begin
            ctrl_o.illegal = 1'b1;
          end
        end else begin
          if (funct3 == 3'b001 && funct7 != 7'b0000000) ctrl_o.illegal = 1'b1;

          if (funct3 == 3'b101 && !(funct7 inside {7'b0000000, 7'b0100000})) ctrl_o.illegal = 1'b1;
        end
      end
      OP_LUI, OP_AUIPC: begin
        ctrl_o.rd_we    = 1'b1;
        ctrl_o.alu_op   = ALU_ADD;
        ctrl_o.op_a_sel = (opcode == OP_LUI)
                    ? OP_A_ZERO : OP_A_PC;
        ctrl_o.op_b_sel = OP_B_IMM;
        ctrl_o.imm_type = IMM_U;
        ctrl_o.wb_sel   = WB_ALU;
      end
      OP_BRANCH: begin
        ctrl_o.rs1_re   = 1'b1;
        ctrl_o.rs2_re   = 1'b1;

        ctrl_o.alu_op   = ALU_ADD;
        ctrl_o.op_a_sel = OP_A_PC;
        ctrl_o.op_b_sel = OP_B_IMM;
        ctrl_o.imm_type = IMM_B;

        unique case (funct3)
          3'b000: ctrl_o.branch_op = BR_EQ;
          3'b001: ctrl_o.branch_op = BR_NE;
          3'b100: ctrl_o.branch_op = BR_LT;
          3'b101: ctrl_o.branch_op = BR_GE;
          3'b110: ctrl_o.branch_op = BR_LTU;
          3'b111: ctrl_o.branch_op = BR_GEU;

          default: ctrl_o.illegal = 1'b1;
        endcase
      end
      OP_JAL, OP_JALR: begin
        ctrl_o.rd_we    = 1'b1;
        ctrl_o.alu_op   = ALU_ADD;
        ctrl_o.op_b_sel = OP_B_IMM;
        ctrl_o.wb_sel   = WB_PC4;

        if (opcode == OP_JAL) begin
          ctrl_o.op_a_sel = OP_A_PC;
          ctrl_o.imm_type = IMM_J;
          ctrl_o.jump_op  = JMP_JAL;
        end else begin
          ctrl_o.rs1_re   = 1'b1;
          ctrl_o.op_a_sel = OP_A_RS1;
          ctrl_o.imm_type = IMM_I;
          ctrl_o.jump_op  = JMP_JALR;

          if (funct3 != 3'b000) ctrl_o.illegal = 1'b1;
        end
      end
      OP_MISC_MEM: begin
        if (funct3 != 3'b000) ctrl_o.illegal = 1'b1;
      end

      OP_SYSTEM: begin
        unique case (instr_i)
          32'h0000_0073: ctrl_o.ecall = 1'b1;
          32'h0010_0073: ctrl_o.ebreak = 1'b1;

          default: ctrl_o.illegal = 1'b1;
        endcase
      end
      default: begin
        ctrl_o.illegal = 1'b1;
      end
    endcase

    if ((ctrl_o.rs1_re && instr_i[19]) ||
        (ctrl_o.rs2_re && instr_i[24]) ||
        (ctrl_o.rd_we  && instr_i[11])) begin
      ctrl_o.illegal = 1'b1;
    end

    if (ctrl_o.illegal) begin
      ctrl_o = '0;
      ctrl_o.illegal = 1'b1;
    end
  end
endmodule
