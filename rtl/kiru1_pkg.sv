package kiru1_pkg;
  localparam int unsigned XLEN = 32;
  localparam int unsigned NUM_REGS = 16;
  localparam int unsigned REG_ADDR_WIDTH = $clog2(NUM_REGS);
  localparam int unsigned INSTR_WIDTH = 32;

  typedef logic [XLEN-1:0] word_t;
  typedef logic [XLEN-1:0] addr_t;
  typedef logic [INSTR_WIDTH-1:0] instr_t;
  typedef logic [REG_ADDR_WIDTH-1:0] reg_addr_t;
  typedef logic [4:0] reg_field_t;

    typedef enum logic [1:0] {
    OP_A_RS1,
    OP_A_PC,
    OP_A_ZERO
  } op_a_sel_t;

  typedef enum logic [1:0] {
    OP_B_RS2,
    OP_B_IMM,
    OP_B_FOUR
  } op_b_sel_t;

  typedef enum logic [6:0] {
    OP_LOAD = 7'b0000011,
    OP_MISC_MEM = 7'b0001111,
    OP_IMM = 7'b0010011,
    OP_AUIPC = 7'b0010111,
    OP_STORE = 7'b0100011,
    OP_REG = 7'b0110011,
    OP_LUI = 7'b0110111,
    OP_BRANCH = 7'b1100011,
    OP_JALR = 7'b1100111,
    OP_JAL = 7'b1101111,
    OP_SYSTEM = 7'b1110011
  } opcode_t;

  typedef enum logic [3:0] {
    ALU_ADD,
    ALU_SUB,
    ALU_AND,
    ALU_OR,
    ALU_XOR,
    ALU_SLL,
    ALU_SRL,
    ALU_SRA,
    ALU_SLT,
    ALU_SLTU
  } alu_op_t;

  typedef enum logic [2:0] {
    IMM_I,
    IMM_S,
    IMM_B,
    IMM_U,
    IMM_J
  } imm_type_t;

  typedef enum logic [1:0] {
    WB_ALU,
    WB_MEM,
    WB_PC4
  } wb_sel_t;

  typedef enum logic [1:0] {
    MEM_BYTE,
    MEM_HALF,
    MEM_WORD
  } mem_size_t;

  typedef enum logic [2:0] {
    BR_NONE,
    BR_EQ,
    BR_NE,
    BR_LT,
    BR_GE,
    BR_LTU,
    BR_GEU
  } branch_op_t;

  typedef enum logic [1:0] {
    JMP_NONE,
    JMP_JAL,
    JMP_JALR
  } jump_op_t;

  typedef struct packed {
    alu_op_t alu_op;
    op_a_sel_t op_a_sel;
    op_b_sel_t op_b_sel;
    imm_type_t imm_type;

    logic rs1_re;
    logic rs2_re;
    logic rd_we;

    logic mem_req;
    logic mem_we;
    logic mem_unsigned;
    mem_size_t mem_size;

    branch_op_t branch_op;
    jump_op_t jump_op;

    wb_sel_t wb_sel;

    logic ecall;
    logic ebreak;
    logic illegal;
  } decode_ctrl_t;
endpackage
