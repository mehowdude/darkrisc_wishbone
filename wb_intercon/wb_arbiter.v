///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef WB_ARBITER_FILE
`define WB_ARBITER_FILE

`timescale 1ns / 1ps

/*
 * File         : wb_arbiter.v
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
 *   This Module is Simple arbiter for multiple Wishbone masters.
 */
module wb_arbiter #(
   parameter [31:0] dw = 32,
   parameter [31:0] aw = 32,
   parameter [31:0] num_hosts = 0,
   parameter [31:0] num_masters = num_hosts
)(
   input                         wb_clk_i,
   input                         wb_rst_i,
   /* Wishbone Master Interface */
   input [num_masters*aw-1:0]    wbm_adr_i,
   input [num_masters*dw-1:0]    wbm_dat_i,
   input [num_masters*4-1:0]     wbm_sel_i,
   input [num_masters-1:0]       wbm_we_i,
   input [num_masters-1:0]       wbm_cyc_i,
   input [num_masters-1:0]       wbm_stb_i,
   output [num_masters*dw-1:0]   wbm_dat_o,
   output [num_masters-1:0]      wbm_ack_o,
   output [num_masters-1:0]      wbm_err_o,
   output [num_masters-1:0]      wbm_rty_o,
   /* Wishbone Slave interface */
   output [aw-1:0]               wbs_adr_o,
   output [dw-1:0]               wbs_dat_o,
   output [3:0]                  wbs_sel_o,
   output                        wbs_we_o,
   output                        wbs_cyc_o,
   output			               wbs_stb_o,
   input [dw-1:0]                wbs_dat_i,
   input			                  wbs_ack_i,
   input			                  wbs_err_i,
   input			                  wbs_rty_i
);

   /* Local Wires */
   wire [$clog2(num_masters)-1:0] grant_encoded;

   /*** Arbiter Unit with Blocking ***/
   arbiter #(
      .PORTS(num_masters),
      .ARB_TYPE_ROUND_ROBIN(1),
      .ARB_BLOCK(1),
      .ARB_LSB_HIGH_PRIORITY(1)
   ) 
   arbiter_unit (
      .clk(wb_clk_i),
      .rst(wb_rst_i),
      .request(wbm_cyc_i),
      .grant_encoded(grant_encoded)
   );

   /* Mux active master */
   assign wbs_adr_o = wbm_adr_i[grant_encoded*aw+:aw];
   assign wbs_dat_o = wbm_dat_i[grant_encoded*dw+:dw];
   assign wbs_sel_o = wbm_sel_i[grant_encoded*4+:4];
   assign wbs_we_o  = wbm_we_i [grant_encoded];
   assign wbs_cyc_o = wbm_cyc_i[grant_encoded];
   assign wbs_stb_o = wbm_stb_i[grant_encoded];
   assign wbm_dat_o = {num_masters{wbs_dat_i}};
   assign wbm_ack_o = ((wbs_ack_i) << grant_encoded);
   assign wbm_err_o = ((wbs_err_i) << grant_encoded);
   assign wbm_rty_o = ((wbs_rty_i) << grant_encoded);

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///