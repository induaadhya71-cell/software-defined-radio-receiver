`timescale 1ns/1ps

module mixer #(
    parameter INPUT_WIDTH = 16,
    parameter LO_WIDTH = 16,
    parameter OUTPUT_WIDTH = 16
)(
    input logic clk,
    input logic reset,

    input logic signed [INPUT_WIDTH-1:0] rf_in,

    input logic signed [LO_WIDTH-1:0] cos_lo,
    input logic signed [LO_WIDTH-1:0] sin_lo,

    output logic signed [OUTPUT_WIDTH-1:0] i_out,
    output logic signed [OUTPUT_WIDTH-1:0] q_out
);

    logic signed [31:0] i_product;
    logic signed [31:0] q_product;

    always_ff @(posedge clk) begin

        if (reset) begin
            i_out <= '0;
            q_out <= '0;
        end

        else begin

            i_product = rf_in * cos_lo;
            q_product = rf_in * sin_lo;

            i_out <= i_product >>> 15;
            q_out <= q_product >>> 15;

        end

    end

endmodule