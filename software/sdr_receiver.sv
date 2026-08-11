`timescale 1ns/1ps

module sdr_receiver #(
    parameter PHASE_WIDTH = 32,
    parameter DATA_WIDTH = 16,
    parameter PHASE_INCREMENT = 32'd429496730
)(
    input logic clk,
    input logic reset,

    input logic signed [DATA_WIDTH-1:0] rf_input,

    output logic signed [DATA_WIDTH-1:0] i_output,
    output logic signed [DATA_WIDTH-1:0] q_output
);

    logic signed [15:0] cos_lo;
    logic signed [15:0] sin_lo;

    logic signed [15:0] mixed_i;
    logic signed [15:0] mixed_q;

    nco #(
        .PHASE_WIDTH(PHASE_WIDTH),
        .OUTPUT_WIDTH(16),
        .PHASE_INCREMENT(PHASE_INCREMENT)
    ) nco_inst (
        .clk(clk),
        .reset(reset),
        .cos_out(cos_lo),
        .sin_out(sin_lo)
    );

    mixer #(
        .INPUT_WIDTH(DATA_WIDTH),
        .LO_WIDTH(16),
        .OUTPUT_WIDTH(DATA_WIDTH)
    ) mixer_inst (
        .clk(clk),
        .reset(reset),
        .rf_in(rf_input),
        .cos_lo(cos_lo),
        .sin_lo(sin_lo),
        .i_out(mixed_i),
        .q_out(mixed_q)
    );

    low_pass_filter #(
        .INPUT_WIDTH(DATA_WIDTH),
        .OUTPUT_WIDTH(DATA_WIDTH),
        .TAPS(8)
    ) i_filter (
        .clk(clk),
        .reset(reset),
        .data_in(mixed_i),
        .data_out(i_output)
    );

    low_pass_filter #(
        .INPUT_WIDTH(DATA_WIDTH),
        .OUTPUT_WIDTH(DATA_WIDTH),
        .TAPS(8)
    ) q_filter (
        .clk(clk),
        .reset(reset),
        .data_in(mixed_q),
        .data_out(q_output)
    );

endmodule