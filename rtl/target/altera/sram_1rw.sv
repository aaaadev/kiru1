module sram_1rw (
    input  logic        clk_i,
    input  logic        en_i,
    input  logic        we_i,
    input  logic [ 3:0] be_i,
    input  logic [ 8:0] addr_i,
    input  logic [31:0] wdata_i,
    output logic [31:0] rdata_o
);
  altsyncram #(
      .intended_device_family("Arria 10"),
      .operation_mode        ("SINGLE_PORT"),
      .ram_block_type        ("M20K"),
      .width_a               (32),
      .widthad_a             (9),
      .numwords_a            (512),
      .width_byteena_a       (4),
      .byte_size             (8),
      .outdata_reg_a         ("UNREGISTERED"),
      .power_up_uninitialized("TRUE")
  ) u_m20k (
      .clock0   (clk_i),
      .address_a(addr_i),
      .data_a   (wdata_i),
      .wren_a   (en_i && we_i),
      .rden_a   (en_i && !we_i),
      .byteena_a(we_i ? be_i : 4'hF),
      .q_a      (rdata_o)
  );
endmodule
