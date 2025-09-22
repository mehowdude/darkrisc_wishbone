///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef SIMPLE_MEMORY_WB_FILE
`define SIMPLE_MEMORY_WB_FILE

`timescale 1ns / 1ps


 `define DEBUGMEM

/*
 * File         : simple_memory_wb.v
 * Project      : Silesian University Of Technology, Semaphore Synchronization Project
 * Creator(s)   : Claire Xenia Wolf (claire@yosyshq.com) and Michal Walichiewicz (michal.walichiewicz@polsl.pl)
 *
 * Modification History:
 *   Rev   Date         Initials  Description of Change
 *   1.0   2015	    		XW        Initial design.
 *   2.0   1-May-2024   	MW        Initial design.
 *
 * Standards/Formatting:
 *   Verilog 2001, 4 soft tab, wide column.
 *
 * Description:
 *   This is simple memory module with a Wishbone Interface from the PicoRV32 Project.
 *   
 */
module simple_memory_wb #(
	parameter [31:0] SECTION_NUM = 32'd0,
	parameter [31:0] mem_size = 13,	// 8192
	parameter [31:0] memory_num = 0
) (
	input clk_i,
	input rst_i,
	/* Wishbone Interface */
	input [31:0] adr_i,
	input [31:0] dat_i,
	output [31:0] dat_o,
	input cyc_i, 
	input stb_i,
	input [3:0] sel_i,
	input  we_i,
	output ack_o, 
	output err_o,
	output rty_o
);

	localparam [31:0] SECTION = 32'h1000_0000 * SECTION_NUM;
	localparam [31:0] sz = (1 << mem_size) - 1;

	assign err_o = 0;
	assign rty_o = 0;

	/* Local Register */
	reg [31:0] mem [sz:0];

	/* Local Wires */
	wire mem_re = cyc_i & stb_i & !we_i;
	wire mem_we = cyc_i & stb_i & we_i;

`ifdef DEBUGMEM
	wire [31:0] dbg_curr_mem = mem[adr_i[mem_size + 1 : 2]];
`endif	

	/*** Data Input Logic ***/
	always @(posedge clk_i) begin
		if (rst_i) begin
			for (int index = 0; index < (sz + 1); index++) begin
				mem[index] = 32'd0;
			end
			`include "../Testbenches/Inputs/verilog/memories.vh"
		end
		else if (mem_we == 1'b1) begin
			mem[adr_i[mem_size + 1 : 2]][31:24] <= !sel_i[3] ? mem[adr_i[mem_size + 1 : 2]][31:24] : dat_i[31:24];
			mem[adr_i[mem_size + 1 : 2]][23:16] <= !sel_i[2] ? mem[adr_i[mem_size + 1 : 2]][23:16] : dat_i[23:16];
			mem[adr_i[mem_size + 1 : 2]][15:08] <= !sel_i[1] ? mem[adr_i[mem_size + 1 : 2]][15:08] : dat_i[15:08];
			mem[adr_i[mem_size + 1 : 2]][07:00] <= !sel_i[0] ? mem[adr_i[mem_size + 1 : 2]][07:00] : dat_i[07:00];
		end
	end

	assign ack_o = (mem_re | mem_we);
	assign dat_o = (mem_re == 1'b1) ? mem[adr_i[mem_size + 1 : 2]] : 32'hxxxx_xxxx;

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///