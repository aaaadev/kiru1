module sram_1rw (
    input  logic        clk_i,
    input  logic        en_i,
    input  logic        we_i,
    input  logic [ 3:0] be_i,
    input  logic [ 8:0] addr_i,
    input  logic [31:0] wdata_i,
    output logic [31:0] rdata_o
);
  xpm_memory_spram #(
      .MEMORY_SIZE       (16384),
      .MEMORY_PRIMITIVE  ("block"),
      .ADDR_WIDTH_A      (9),
      .WRITE_DATA_WIDTH_A(32),
      .READ_DATA_WIDTH_A (32),
      .BYTE_WRITE_WIDTH_A(8),
      .READ_LATENCY_A    (1),
      .WRITE_MODE_A      ("no_change"),
      .USE_MEM_INIT      (0),
      .ECC_MODE          ("no_ecc")
  ) u_bram (
      .clka (clk_i),
      .ena  (en_i),
      .wea  ({4{we_i}} & be_i),
      .addra(addr_i),
      .dina (wdata_i),
      .douta(rdata_o),

      .rsta          (1'b0),
      .regcea        (1'b1),
      .sleep         (1'b0),
      .injectsbiterra(1'b0),
      .injectdbiterra(1'b0),
      .sbiterra      (),
      .dbiterra      ()
  );
endmodule
