`default_nettype none

module kiru1_operand_unit
  import kiru1_pkg::*;
(
    input logic clk_i,
    input logic rst_ni,

    input logic valid_i,

    input reg_addr_t rs1_i,
    input reg_addr_t rs2_i,
    input logic use_rs1_i,
    input logic use_rs2_i,

    input logic wb_en_i,
    input reg_addr_t wb_addr_i,
    input word_t wb_data_i,

    output word_t rs1_data_o,
    output word_t rs2_data_o,
    output logic  stall_o
);
  // Regfile
  reg_addr_t raddr;
  word_t rdata;

  // Operand Buffer
  logic hit_rs1;
  logic hit_rs2;
  word_t buffer_data;

  // Buffer Controller
  logic buffer_update;
  reg_addr_t buffer_tag;
  word_t buffer_wdata;

  // Control
  logic operand_stall;
  logic wb_fire;

  assign stall_o = valid_i & operand_stall;
  assign wb_fire = rst_ni & valid_i & !operand_stall & wb_en_i;

  kiru1_regfile u_regfile (
      .clk_i(clk_i),
      .raddr_i(raddr),
      .rdata_o(rdata),
      .we_i(wb_fire),
      .waddr_i(wb_addr_i),
      .wdata_i(wb_data_i)
  );

  kiru1_operand_buffer u_buffer (
      .clk_i    (clk_i),
      .rst_ni   (rst_ni),
      .update_i (buffer_update),
      .tag_i    (buffer_tag),
      .data_i   (buffer_wdata),
      .rs1_i    (rs1_i),
      .rs2_i    (rs2_i),
      .hit_rs1_o(hit_rs1),
      .hit_rs2_o(hit_rs2),
      .data_o   (buffer_data)
  );

  kiru1_operand_scheduler u_scheduler (
      .rs1_i        (rs1_i),
      .rs2_i        (rs2_i),
      .use_rs1_i    (use_rs1_i),
      .use_rs2_i    (use_rs2_i),
      .hit_rs1_i    (hit_rs1),
      .hit_rs2_i    (hit_rs2),
      .rf_rdata_i   (rdata),
      .buffer_data_i(buffer_data),
      .rf_raddr_o   (raddr),
      .stall_o      (operand_stall),
      .rs1_data_o   (rs1_data_o),
      .rs2_data_o   (rs2_data_o)
  );

  kiru1_buffer_controller u_controller (
      .valid_i   (valid_i),
      .stall_i   (operand_stall),
      .rf_raddr_i(raddr),
      .rf_rdata_i(rdata),
      .wb_en_i   (wb_fire),
      .wb_addr_i (wb_addr_i),
      .wb_data_i (wb_data_i),
      .update_o  (buffer_update),
      .tag_o     (buffer_tag),
      .data_o    (buffer_wdata)
  );

endmodule
