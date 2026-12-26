module sram_1rw (
    input  logic        clk_i,
    input  logic        en_i,
    input  logic        we_i,
    input  logic [ 3:0] be_i,
    input  logic [ 8:0] addr_i,
    input  logic [31:0] wdata_i,
    output logic [31:0] rdata_o
);
  logic [31:0] bit_mask;

  for (genvar i = 0; i < 4; i++) begin : gen_mask
    assign bit_mask[i*8+:8] = {8{be_i[i]}};
  end

  RM_IHPSG13_1P_512x32_c2_bm_bist u_sram (
      .A_CLK (clk_i),
      .A_MEN (en_i),
      .A_WEN (en_i && we_i),
      .A_REN (en_i && !we_i),
      .A_ADDR(addr_i),
      .A_DIN (wdata_i),
      .A_DOUT(rdata_o),
      .A_BM  (bit_mask),
      .A_DLY (1'b1),

      .A_BIST_CLK (1'b0),
      .A_BIST_EN  (1'b0),
      .A_BIST_MEN (1'b0),
      .A_BIST_WEN (1'b0),
      .A_BIST_REN (1'b0),
      .A_BIST_ADDR('0),
      .A_BIST_DIN ('0),
      .A_BIST_BM  ('0)
  );
endmodule
