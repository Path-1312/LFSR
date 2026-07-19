`timescale 1ns / 1ps

module lfsr_16bit (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        enable,
    input  wire        load_seed,
    input  wire [15:0] seed_in,
    output reg  [15:0] prbs_out
);

    wire feedback = prbs_out[15] ^ prbs_out[13] ^ prbs_out[12] ^ prbs_out[10];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prbs_out <= 16'hACE1;
        end else if (load_seed) begin
            prbs_out <= seed_in;
        end else if (enable) begin
            prbs_out <= {prbs_out[14:0], feedback};
        end
    end

endmodule
