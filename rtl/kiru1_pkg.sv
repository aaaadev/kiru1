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
endpackage
