`timescale 1ns/1ps

module nco #(
    parameter PHASE_WIDTH = 32,
    parameter OUTPUT_WIDTH = 16,
    parameter PHASE_INCREMENT = 32'd429496730
)(
    input  logic clk,
    input  logic reset,

    output logic signed [OUTPUT_WIDTH-1:0] cos_out,
    output logic signed [OUTPUT_WIDTH-1:0] sin_out
);

    logic [PHASE_WIDTH-1:0] phase_acc;

    always_ff @(posedge clk) begin
        if (reset) begin
            phase_acc <= '0;
        end
        else begin
            phase_acc <= phase_acc + PHASE_INCREMENT;
        end
    end

    /*
     * Simulation-friendly NCO approximation.
     *
     * The upper 8 bits represent 256 phase positions.
     * This LUT is generated using a mathematical approximation
     * through a case statement.
     */

    always_comb begin
        case (phase_acc[31:24])

            8'd0:   begin cos_out = 16'sd32767; sin_out = 16'sd0; end
            8'd16:  begin cos_out = 16'sd30273; sin_out = 16'sd12539; end
            8'd32:  begin cos_out = 16'sd23170; sin_out = 16'sd23170; end
            8'd48:  begin cos_out = 16'sd12539; sin_out = 16'sd30273; end
            8'd64:  begin cos_out = 16'sd0;     sin_out = 16'sd32767; end
            8'd80:  begin cos_out = -16'sd12539; sin_out = 16'sd30273; end
            8'd96:  begin cos_out = -16'sd23170; sin_out = 16'sd23170; end
            8'd112: begin cos_out = -16'sd30273; sin_out = 16'sd12539; end
            8'd128: begin cos_out = -16'sd32767; sin_out = 16'sd0; end
            8'd144: begin cos_out = -16'sd30273; sin_out = -16'sd12539; end
            8'd160: begin cos_out = -16'sd23170; sin_out = -16'sd23170; end
            8'd176: begin cos_out = -16'sd12539; sin_out = -16'sd30273; end
            8'd192: begin cos_out = 16'sd0;     sin_out = -16'sd32767; end
            8'd208: begin cos_out = 16'sd12539;  sin_out = -16'sd30273; end
            8'd224: begin cos_out = 16'sd23170;  sin_out = -16'sd23170; end
            8'd240: begin cos_out = 16'sd30273;  sin_out = -16'sd12539; end

            default: begin
                cos_out = 16'sd32767;
                sin_out = 16'sd0;
            end

        endcase
    end

endmodule