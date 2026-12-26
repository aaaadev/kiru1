// Minimal behavioral simulation model for the altsyncram configuration used by
// rtl/target/altera/sram_1rw.sv (Arria 10, M20K, SINGLE_PORT).
// Public Quartus vendor simulation libraries were not available as a matching
// modern altsyncram model, so this implements the subset of parameters/ports
// exercised by the wrapper.

module altsyncram #(
    parameter intended_device_family   = "Arria 10",
    parameter operation_mode           = "SINGLE_PORT",
    parameter ram_block_type           = "M20K",
    parameter width_a                  = 32,
    parameter widthad_a                = 9,
    parameter numwords_a               = 512,
    parameter width_byteena_a          = 4,
    parameter byte_size                = 8,
    parameter outdata_reg_a            = "UNREGISTERED",
    parameter power_up_uninitialized   = "TRUE"
) (
    input  logic                   clock0,
    input  logic [widthad_a-1:0]   address_a,
    input  logic [width_a-1:0]     data_a,
    input  logic                   wren_a,
    input  logic                   rden_a,
    input  logic [width_byteena_a-1:0] byteena_a,
    output logic [width_a-1:0]     q_a
);

    logic [width_a-1:0] mem [0:numwords_a-1];

    always_ff @(posedge clock0) begin
        if (wren_a) begin
            for (int b = 0; b < width_byteena_a; b++) begin
                if (byteena_a[b]) begin
                    mem[address_a][b*byte_size +: byte_size] <= data_a[b*byte_size +: byte_size];
                end
            end
        end
        if (rden_a) begin
            q_a <= mem[address_a];
        end
    end

endmodule
