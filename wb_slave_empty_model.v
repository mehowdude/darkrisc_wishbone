///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef WB_SLAVE_EMPTY_MODEL_FILE
`define WB_SLAVE_EMPTY_MODEL_FILE

`timescale 1ns / 1ps

/*
 * File         : wb_slave_empty_model.v
 * Project      : Silesian University Of Technology, Semaphore Synchronization Project
 * Creator(s)   : Michal Walichiewicz (michal.walichiewicz@polsl.pl)
 *
 * Modification History:
 *   Rev   Date         Initials  Description of Change
 *   1.0   1-May-2024   	MW        Initial design.
 *
 * Standards/Formatting:
 *   Verilog 2001, 4 soft tab, wide column.
 *
 * Description:
 *   This Module is a Wishbone Slave Empty Model.
 *   
 */
module wb_slave_empty_model #(
	parameter [31:0] SECTION_NUM = 32'd0
)(	
	input wb_clk, 
	input wb_rst,
	input [31:0] wb_slave_adr, 
	input [31:0] wb_slave_dat,
	output reg [31:0] wb_slave_rdt,
	input wb_slave_cyc, 
	input wb_slave_stb,
	input [3:0]	wb_slave_sel,
	input wb_slave_we,
	output reg wb_slave_ack, 
	output reg wb_slave_err, 
	output reg wb_slave_rty
);

	localparam [31:0] SECTION = 32'h1000_0000 * SECTION_NUM;

	localparam [31:0]	clear_both	= SECTION + 32'h00000000,
						set_both	= SECTION + 32'h00000004,
						toggle_err	= SECTION + 32'h00000008,
						toggle_rty	= SECTION + 32'h0000000C;

	/* Local Wires */
	wire mem_re = wb_slave_cyc & wb_slave_stb & !wb_slave_we;
	wire mem_we = wb_slave_cyc & wb_slave_stb & wb_slave_we;
	
	always @(posedge wb_clk) begin
		if (wb_rst) begin
			wb_slave_rdt <= 32'd0;
			wb_slave_err <= 1'b0;
	 		wb_slave_rty <= 1'b0;
		end
		else begin
			if (mem_we == 1'b1) begin
				wb_slave_rdt[31:24] <= !wb_slave_sel[3] ? wb_slave_rdt[31:24] : wb_slave_dat[31:24];
				wb_slave_rdt[23:16] <= !wb_slave_sel[2] ? wb_slave_rdt[23:16] : wb_slave_dat[23:16];
				wb_slave_rdt[15:08] <= !wb_slave_sel[1] ? wb_slave_rdt[15:08] : wb_slave_dat[15:08];
				wb_slave_rdt[07:00] <= !wb_slave_sel[0] ? wb_slave_rdt[07:00] : wb_slave_dat[07:00];
			end
			
			if (wb_slave_adr == clear_both) begin
				wb_slave_err <= 1'b0;
	 			wb_slave_rty <= 1'b0;
			end
			else if (wb_slave_adr == set_both) begin
				wb_slave_err <= 1'b1;
	 			wb_slave_rty <= 1'b1;
			end
			else if (wb_slave_adr == toggle_err) begin
				wb_slave_err <= ~wb_slave_err;
			end
			else if (wb_slave_adr == toggle_rty) begin
				wb_slave_rty <= ~wb_slave_rty;
			end

		end
	end

	assign wb_slave_ack = (mem_re | mem_we);

endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///