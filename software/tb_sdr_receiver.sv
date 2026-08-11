`timescale 1ns/1ps

module tb_sdr_receiver;

    logic clk;
    logic reset;

    logic signed [15:0] rf_input;

    logic signed [15:0] i_output;
    logic signed [15:0] q_output;

    integer sample_count;

    /*
     * 100 MHz clock
     */
    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end

    /*
     * SDR receiver
     */
    sdr_receiver #(
        .PHASE_INCREMENT(32'd429496730)
    ) dut (
        .clk(clk),
        .reset(reset),
        .rf_input(rf_input),
        .i_output(i_output),
        .q_output(q_output)
    );

    /*
     * Generate RF input.
     *
     * This is a simplified digital RF waveform.
     */
    initial begin

        rf_input = 0;
        reset = 1;

        sample_count = 0;

        #100;

        reset = 0;

        /*
         * Generate approximately 20,000 samples.
         */
        repeat (20000) begin

            @(posedge clk);

            /*
             * Simple repeating waveform.
             *
             * Values approximate a sinusoidal RF signal.
             */
            case (sample_count % 16)

                0:  rf_input <= 0;
                1:  rf_input <= 12539;
                2:  rf_input <= 23170;
                3:  rf_input <= 30273;
                4:  rf_input <= 32767;
                5:  rf_input <= 30273;
                6:  rf_input <= 23170;
                7:  rf_input <= 12539;
                8:  rf_input <= 0;
                9:  rf_input <= -12539;
                10: rf_input <= -23170;
                11: rf_input <= -30273;
                12: rf_input <= -32767;
                13: rf_input <= -30273;
                14: rf_input <= -23170;
                15: rf_input <= -12539;

            endcase

            sample_count = sample_count + 1;

        end

        #100;

        $display("==========================================");
        $display(" SDR RECEIVER SIMULATION COMPLETE");
        $display(" Samples processed = %0d", sample_count);
        $display("==========================================");

        $finish;

    end

    /*
     * Generate waveform file.
     */
    initial begin

        $dumpfile("sdr_receiver.vcd");

        $dumpvars(0, tb_sdr_receiver);

    end

    /*
     * Monitor receiver output.
     */
    always @(posedge clk) begin

        if (!reset) begin

            if (sample_count % 500 == 0) begin

                $display(
                    "Time=%0t RF=%d I=%d Q=%d",
                    $time,
                    rf_input,
                    i_output,
                    q_output
                );

            end

        end

    end

endmodule