`default_nettype none

module kiru1_operand_scheduler
    import kiru1_pkg::*;
(
    input reg_addr_t rs1_i,
    input reg_addr_t rs2_i,

    input logic use_rs1_i,
    input logic use_rs2_i,

    input logic hit_rs1_i,
    input logic hit_rs2_i,

    input word_t rf_rdata_i,
    input word_t buffer_data_i,

    output reg_addr_t rf_raddr_o,
    output logic stall_o,

    output word_t rs1_data_o,
    output word_t rs2_data_o
);

    logic need_rs1, need_rs2;

    always_comb begin
        need_rs1 = use_rs1_i & ~hit_rs1_i & (rs1_i != 0);
        need_rs2 = use_rs2_i & ~hit_rs2_i & (rs2_i != 0);
        stall_o = need_rs1 & need_rs2 & (rs1_i != rs2_i);
        rf_raddr_o = need_rs1 ? rs1_i : (need_rs2 ? rs2_i : '0);
    end

    always_comb begin
        rs1_data_o = need_rs1 ? rf_rdata_i : ((use_rs1_i & hit_rs1_i) ? buffer_data_i : '0);
        rs2_data_o = need_rs2 ? rf_rdata_i : ((use_rs2_i & hit_rs2_i) ? buffer_data_i : '0);
    end

endmodule
