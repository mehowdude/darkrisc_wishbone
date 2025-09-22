///---------------------------------------------------------------------------------------------///
///------------------------------------START_OF_FILE--------------------------------------------///
///---------------------------------------------------------------------------------------------///

`ifndef MAIN_TESTBENCH_FILE
`define MAIN_TESTBENCH_FILE

`timescale 1ns / 1ps

/*
 * File         : TestBench.v
 * Project      : Silesian University Of Technology, Semaphore Synchronization Project
 * Creator(s)   : Michal Walichiewicz (michal.walichiewicz@polsl.pl)
 *
 * Standards/Formatting:
 *   Verilog 2001, 4 soft tab, wide column.
 *
 * Description:
 *   This is the Main Testbench of a Top Module
 */
module TestBench;

   localparam [31:0] reseting_time  = 16,
                     testing_time   = 20000;

   reg wb_clk;
	reg wb_rst;

   wb_intercon_top wb_intercon_top_u (
      .wb_clk(wb_clk),
      .wb_rst(wb_rst)
   );
   
   initial begin
       /* Initial Setup */
      $dumpfile("Testbenches/Outputs/VCD/TestBench.vcd");
      $dumpvars(0, TestBench);

      /* Start Testing */
      $display("\n\n-------------------[START-TEST]-----------------\n\n");

      /* Start Initial Values */
      wb_clk = 0;
      wb_rst = 1;

      /* Reseting Phase */
      repeat(reseting_time) begin
         #5 wb_clk = ~wb_clk;
      end

      /* End of Reseting */
      wb_rst = 0;

      /* Testing Phase */
      repeat(testing_time) begin
         #5 wb_clk = ~wb_clk;
      end
      
      /* End of Testing */
      $display("\n\n--------------------[END-TEST]------------------\n\n");
      $finish;
   end
   
   /* Clock Counter */
   reg [31:0] clock_counter;
   
   always @(posedge wb_clk) begin
      if (wb_rst) clock_counter <= 0;
      else clock_counter <= clock_counter + 1;
   end
   
endmodule

`endif

///---------------------------------------------------------------------------------------------///
///-------------------------------------END_OF_FILE---------------------------------------------///
///---------------------------------------------------------------------------------------------///