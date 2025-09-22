///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef PRIORITY_ENCODER_FILE
`define PRIORITY_ENCODER_FILE

`timescale 1ns / 1ps

/*
 * File         : priority_encoder.v
 * Project      : Silesian University Of Technology, Semaphore Synchronization Project
 * Creator(s)   : Alex Forencich (alex@alexforencich.com) and Michal Walichiewicz (michal.walichiewicz@polsl.pl)
 *
 * Modification History:
 *   Rev   Date         Initials  Description of Change
 *   1.0   2014-2021	    AF        Initial design.
 *   2.0   1-May-2024   	MW        Updated design.
 *
 * Standards/Formatting:
 *   Verilog 2001, 4 soft tab, wide column.
 *
 * Description:
 *   This Module is a parametrizable priority encoder.
 */
module priority_encoder #(
    parameter [31:0] WIDTH = 4,
    /* LSB priority selection */
    parameter [0:0] LSB_HIGH_PRIORITY = 1
)(
    input  [WIDTH-1:0]         input_unencoded,
    output                     output_valid,
    output [$clog2(WIDTH)-1:0] output_encoded,
    output [WIDTH-1:0]         output_unencoded
);

    localparam LEVELS = WIDTH > 2 ? $clog2(WIDTH) : 1;
    localparam W = 2**LEVELS;

    /* pad input to even power of two */
    wire [W-1:0] input_padded = {{W-WIDTH{1'b0}}, input_unencoded};
    wire [W/2-1:0] stage_valid[LEVELS-1:0];
    wire [W/2-1:0] stage_enc[LEVELS-1:0];

    /*** Generating Encoding and Compressing Loops ***/
    generate
        genvar l, n;
        /* process input bits; generate valid bit and encoded bit for each pair */
        for (n = 0; n < W/2; n++) begin : loop_in
            assign stage_valid[0][n] = |input_padded[n*2+1:n*2];
            if (LSB_HIGH_PRIORITY) begin
                /* bit 0 is highest priority */
                assign stage_enc[0][n] = !input_padded[n*2+0];
            end 
            else begin
                /* bit 0 is lowest priority */
                assign stage_enc[0][n] = input_padded[n*2+1];
            end
        end

        /* compress down to single valid bit and encoded bus */
        for (l = 1; l < LEVELS; l++) begin : loop_levels
            for (n = 0; n < W/(2*2**l); n++) begin : loop_compress
                assign stage_valid[l][n] = |stage_valid[l-1][n*2+1:n*2];
                if (LSB_HIGH_PRIORITY) begin
                    /* bit 0 is highest priority */
                    assign stage_enc[l][(n+1)*(l+1)-1:n*(l+1)] = stage_valid[l-1][n*2+0] ? {1'b0, stage_enc[l-1][(n*2+1)*l-1:(n*2+0)*l]} : {1'b1, stage_enc[l-1][(n*2+2)*l-1:(n*2+1)*l]};
                end 
                else begin
                    /* bit 0 is lowest priority */
                    assign stage_enc[l][(n+1)*(l+1)-1:n*(l+1)] = stage_valid[l-1][n*2+1] ? {1'b1, stage_enc[l-1][(n*2+2)*l-1:(n*2+1)*l]} : {1'b0, stage_enc[l-1][(n*2+1)*l-1:(n*2+0)*l]};
                end
            end
        end
    endgenerate

    assign output_valid = stage_valid[LEVELS-1];
    assign output_encoded = stage_enc[LEVELS-1];
    assign output_unencoded = 1 << output_encoded;

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///