module kiru1 (
    input logic clk_i,
    input logic rst_ni,

    input logic [31:0] boot_addr_i,

    output logic imem_req_o,
    output logic [31:0] imem_addr_o,

    input logic imem_gnt_i,
    input logic imem_rvalid_i,
    input logic [31:0] imem_rdata_i,
    input logic imem_err_i,

    output logic dmem_req_o,
    output logic [31:0] dmem_addr_o,
    output logic dmem_we_o,
    output logic [3:0] dmem_be_o,
    output logic [31:0] dmem_wdata_o,

    input logic dmem_gnt_i,
    input logic dmem_rvalid_i,
    input logic [31:0] dmem_rdata_i,
    input logic dmem_err_i,

    output logic trap_o,
    output logic [31:0] trap_pc_o,
    output logic [31:0] trap_cause_i
);

endmodule
