`timescale 1ns/1ps

module low_pass_filter #(
    parameter INPUT_WIDTH = 16,
    parameter OUTPUT_WIDTH = 16,
    parameter TAPS = 8
)(
    input logic clk,
    input logic reset,

    input logic signed [INPUT_WIDTH-1:0] data_in,

    output logic signed [OUTPUT_WIDTH-1:0] data_out
);

    logic signed [INPUT_WIDTH-1:0] delay_line [0:TAPS-1];

    integer i;
    integer accumulator;

    always_ff @(posedge clk) begin

        if (reset) begin

            for (i = 0; i < TAPS; i = i + 1)
                delay_line[i] <= '0;

            data_out <= '0;

        end

        else begin

            for (i = TAPS-1; i > 0; i = i - 1)
                delay_line[i] <= delay_line[i-1];

            delay_line[0] <= data_in;

            accumulator = 0;

            for (i = 0; i < TAPS; i = i + 1)
                accumulator = accumulator + delay_line[i];

            data_out <= accumulator / TAPS;

        end

    end

endmodule