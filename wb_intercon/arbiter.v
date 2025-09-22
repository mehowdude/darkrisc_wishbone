///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef ARBITER_ARB_BLOCK_FILE
`define ARBITER_ARB_BLOCK_FILE

`timescale 1ns / 1ps

/*
 * File         : arbiter.v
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
 *   This Module is a Arbiter which Supports priority, round-robin arbitration and blocking at request.
 */
module arbiter # (
    parameter [31:0] PORTS = 4,
    /* select round robin arbitration */
    parameter [0:0] ARB_TYPE_ROUND_ROBIN = 1,
    /* blocking arbiter enable */
    parameter [0:0] ARB_BLOCK = 1,
    /* LSB priority selection */
    parameter [0:0] ARB_LSB_HIGH_PRIORITY = 1
)(
    input                           clk,
    input                           rst,
    input [PORTS-1:0]               request,
    output reg [PORTS-1:0]          grant,
    output reg [$clog2(PORTS)-1:0]  grant_encoded
);

    /* Local Registers for Storing Granted Masters */
    reg [PORTS-1:0] grant_next;
    reg [$clog2(PORTS)-1:0] grant_encoded_next;

    /* Local Wires Unmasked Requesters */
    wire request_valid;
    wire [$clog2(PORTS)-1:0] request_index;
    wire [PORTS-1:0] request_mask;

    /*** Priority Encoder for Unmasked Bits ***/
    priority_encoder #(
        .WIDTH(PORTS),
        .LSB_HIGH_PRIORITY(ARB_LSB_HIGH_PRIORITY)
    )
    priority_encoder_inst (
        .input_unencoded(request),
        .output_valid(request_valid),
        .output_encoded(request_index),
        .output_unencoded(request_mask)
    );

    /*** Generating Logic for Granting according to Round Robin or no Algorithm ***/
    generate 
        if (ARB_TYPE_ROUND_ROBIN) begin : round_robin

            /* Local Registers To Alternate between Masked and Unmasked */
            reg [PORTS-1:0] mask_reg; 
            reg [PORTS-1:0] mask_next;

            /* Local Wires Masked Requesters */
            wire masked_request_valid;
            wire [$clog2(PORTS)-1:0] masked_request_index;
            wire [PORTS-1:0] masked_request_mask;
            
            /*** Priority Encoder for Masked Bits ***/
            priority_encoder #(
                .WIDTH(PORTS),
                .LSB_HIGH_PRIORITY(ARB_LSB_HIGH_PRIORITY)
            )
            priority_encoder_masked (
                .input_unencoded(request & mask_reg),
                .output_valid(masked_request_valid),
                .output_encoded(masked_request_index),
                .output_unencoded(masked_request_mask)
            );

            always @(*) begin

                grant_next = 0;
                grant_encoded_next = 0;
                mask_next = mask_reg;

                if (ARB_BLOCK && (grant & request)) begin
                    /* granted request still asserted; hold it */
                    grant_next = grant;
                    grant_encoded_next = grant_encoded;
                end 
                else if (request_valid) begin
                    if (masked_request_valid) begin
                        grant_next = masked_request_mask;
                        grant_encoded_next = masked_request_index;
                        if (ARB_LSB_HIGH_PRIORITY) begin
                            mask_next = {PORTS{1'b1}} << (masked_request_index + 1);
                        end 
                        else begin
                            mask_next = {PORTS{1'b1}} >> (PORTS - masked_request_index);
                        end
                    end 
                    else begin
                        grant_next = request_mask;
                        grant_encoded_next = request_index;
                        if (ARB_LSB_HIGH_PRIORITY) begin
                            mask_next = {PORTS{1'b1}} << (request_index + 1);
                        end 
                        else begin
                            mask_next = {PORTS{1'b1}} >> (PORTS - request_index);
                        end
                    end
                end
            end

            always @(posedge clk) begin
                if (rst) begin
                    grant <= 0;
                    grant_encoded <= 0;
                    mask_reg <= 0;
                end 
                else begin
                    grant <= grant_next;
                    grant_encoded <= grant_encoded_next;
                    mask_reg <= mask_next;
                end
            end

        end : round_robin

        else begin : no_algorithm

            always @(*) begin

                grant_next = 0;
                grant_encoded_next = 0;

                if (ARB_BLOCK && (grant & request)) begin
                    /* granted request still asserted; hold it */
                    grant_next = grant;
                    grant_encoded_next = grant_encoded;
                end 
                else if (request_valid) begin
                    grant_next = request_mask;
                    grant_encoded_next = request_index;
                end
            end

            always @(posedge clk) begin
                if (rst) begin
                    grant <= 0;
                    grant_encoded <= 0;
                end 
                else begin
                    grant <= grant_next;
                    grant_encoded <= grant_encoded_next;
                end
            end

        end : no_algorithm
        
    endgenerate

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///