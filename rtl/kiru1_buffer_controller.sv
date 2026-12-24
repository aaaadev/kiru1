`default_nettype none

module kiru1_buffer_controller
    import kiru1_pkg::*;
(
    input logic valid_i,
    input logic stall_i,

    input reg_addr_t rf_raddr_i,
    input word_t rf_rdata_i,
    
    input logic wb_en_i,
    input reg_addr_t wb_addr_i,
    input word_t wb_data_i,

    output logic update_o,
    output reg_addr_t tag_o,
    output word_t data_o
);

    logic fill, writeback;

    always_comb begin
        fill = valid_i & stall_i;
        writeback = valid_i & !stall_i & wb_en_i & |wb_addr_i;
        update_o = fill | writeback;
        tag_o = writeback ? wb_addr_i : rf_raddr_i;
        data_o = writeback ? wb_data_i : rf_rdata_i;
    end

endmodule
