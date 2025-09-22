///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef WB_MUX_FILE
`define WB_MUX_FILE

`timescale 1ns / 1ps

/*
 * File         : wb_mux.v
 * Project      : Silesian University Of Technology, Semaphore Synchronization Project
 * Creator(s)   : Olof Kindgren (olof.kindgren@gmail.com) and Michal Walichiewicz (michal.walichiewicz@polsl.pl)
 *
 * Modification History:
 *   Rev   Date         Initials  Description of Change
 *   1.0   2013-2019	      OK        Initial design.
 *   2.0   1-May-2024      MW        Updated design.
 *
 * Standards/Formatting:
 *   Verilog 2001, 4 soft tab, wide column.
 *
 * Description:
 *   This Module is Simple mux with an arbitrary number of slaves.
 */
module wb_mux #(
   parameter [31:0] dw = 32,                  // Data width
   parameter [31:0] aw = 32,                  // Address width
   parameter [31:0] num_devices = 2,          // Number of devices
   parameter [31:0] num_slaves = num_devices, // Number of devices (deprecated)
   parameter [num_slaves*aw-1:0] MATCH_ADDR = 0,
   parameter [num_slaves*aw-1:0] MATCH_MASK = 0
)(
   input                      wb_clk_i,
   input                      wb_rst_i,
   /* Master Interface */
   input [aw-1:0]             wbm_adr_i,
   input [dw-1:0]             wbm_dat_i,
   input [3:0]                wbm_sel_i,
   input                      wbm_we_i,
   input                      wbm_cyc_i,
   input                      wbm_stb_i,
   output [dw-1:0]            wbm_dat_o,
   output                     wbm_ack_o,
   output                     wbm_err_o,
   output                     wbm_rty_o,
   /* Wishbone Slave interface */
   output [num_slaves*aw-1:0] wbs_adr_o,
   output [num_slaves*dw-1:0] wbs_dat_o,
   output [num_slaves*4-1:0]  wbs_sel_o,
   output [num_slaves-1:0]    wbs_we_o,
   output [num_slaves-1:0]    wbs_cyc_o,
   output [num_slaves-1:0]    wbs_stb_o,
   input [num_slaves*dw-1:0]  wbs_dat_i,
   input [num_slaves-1:0]     wbs_ack_i,
   input [num_slaves-1:0]     wbs_err_i,
   input [num_slaves-1:0]     wbs_rty_i
);

   /* Use parameter instead of localparam to work around a bug in Xilinx ISE */
   localparam slave_sel_bits = num_slaves > 1 ? $clog2(num_slaves) : 1;

   /* Local Wires */
   wire [slave_sel_bits-1:0] slave_sel;
   wire [num_slaves-1:0] match;

   /* Local Register */
   reg wbm_err;

   /*** Generate Reachable Address ***/
   generate
      genvar idx;
      for(idx = 0; idx < num_slaves; idx++) begin
	      assign match[idx] = ((wbm_adr_i & MATCH_MASK[idx*aw+:aw]) == MATCH_ADDR[idx*aw+:aw]);
      end
   endgenerate

   /*** Find First 1 - Start from MSB and count downwards, returns 0 when no bit set ***/
   function [slave_sel_bits-1:0] ff1 (input [num_slaves-1:0] in);
      begin
	      ff1 = 0;
         for (int i = num_slaves - 1; i >= 0; i--) begin
            if (in[i]) ff1 = i;
	      end
      end
   endfunction

   /*** Return err signal if address is unreachable ***/
   always @(posedge wb_clk_i) begin
      wbm_err <= wbm_cyc_i & !(|match);
   end

   /* select slave */
   assign slave_sel = ff1(match);

   /* Mux active slave */
   assign wbs_adr_o = {num_slaves{wbm_adr_i}};
   assign wbs_dat_o = {num_slaves{wbm_dat_i}};
   assign wbs_sel_o = {num_slaves{wbm_sel_i}};
   assign wbs_we_o  = {num_slaves{wbm_we_i}};
   assign wbs_cyc_o = match & (wbm_cyc_i << slave_sel);
   assign wbs_stb_o = {num_slaves{wbm_stb_i}};
   assign wbm_dat_o = wbs_dat_i[slave_sel*dw+:dw];
   assign wbm_ack_o = wbs_ack_i[slave_sel];
   assign wbm_err_o = wbs_err_i[slave_sel] | wbm_err;
   assign wbm_rty_o = wbs_rty_i[slave_sel];

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///