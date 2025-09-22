	wire [31:0] wb_core_0_adr;
	wire [31:0] wb_core_0_dat;
	wire  [3:0] wb_core_0_sel;
	wire        wb_core_0_we;
	wire        wb_core_0_cyc;
	wire        wb_core_0_stb;
	wire [31:0] wb_core_0_rdt;
	wire        wb_core_0_ack;
	wire        wb_core_0_err;
	wire        wb_core_0_rty;
	wire [31:0] wb_core_1_adr;
	wire [31:0] wb_core_1_dat;
	wire  [3:0] wb_core_1_sel;
	wire        wb_core_1_we;
	wire        wb_core_1_cyc;
	wire        wb_core_1_stb;
	wire [31:0] wb_core_1_rdt;
	wire        wb_core_1_ack;
	wire        wb_core_1_err;
	wire        wb_core_1_rty;
	wire [31:0] wb_core_2_adr;
	wire [31:0] wb_core_2_dat;
	wire  [3:0] wb_core_2_sel;
	wire        wb_core_2_we;
	wire        wb_core_2_cyc;
	wire        wb_core_2_stb;
	wire [31:0] wb_core_2_rdt;
	wire        wb_core_2_ack;
	wire        wb_core_2_err;
	wire        wb_core_2_rty;
	wire [31:0] wb_slave_0_adr;
	wire [31:0] wb_slave_0_dat;
	wire  [3:0] wb_slave_0_sel;
	wire        wb_slave_0_we;
	wire        wb_slave_0_cyc;
	wire        wb_slave_0_stb;
	wire [31:0] wb_slave_0_rdt;
	wire        wb_slave_0_ack;
	wire        wb_slave_0_err;
	wire        wb_slave_0_rty;
	wire [31:0] wb_slave_1_adr;
	wire [31:0] wb_slave_1_dat;
	wire  [3:0] wb_slave_1_sel;
	wire        wb_slave_1_we;
	wire        wb_slave_1_cyc;
	wire        wb_slave_1_stb;
	wire [31:0] wb_slave_1_rdt;
	wire        wb_slave_1_ack;
	wire        wb_slave_1_err;
	wire        wb_slave_1_rty;
	wire [31:0] wb_slave_2_adr;
	wire [31:0] wb_slave_2_dat;
	wire  [3:0] wb_slave_2_sel;
	wire        wb_slave_2_we;
	wire        wb_slave_2_cyc;
	wire        wb_slave_2_stb;
	wire [31:0] wb_slave_2_rdt;
	wire        wb_slave_2_ack;
	wire        wb_slave_2_err;
	wire        wb_slave_2_rty;
	wire [31:0] wb_slave_3_adr;
	wire [31:0] wb_slave_3_dat;
	wire  [3:0] wb_slave_3_sel;
	wire        wb_slave_3_we;
	wire        wb_slave_3_cyc;
	wire        wb_slave_3_stb;
	wire [31:0] wb_slave_3_rdt;
	wire        wb_slave_3_ack;
	wire        wb_slave_3_err;
	wire        wb_slave_3_rty;
	wire [31:0] wb_slave_4_adr;
	wire [31:0] wb_slave_4_dat;
	wire  [3:0] wb_slave_4_sel;
	wire        wb_slave_4_we;
	wire        wb_slave_4_cyc;
	wire        wb_slave_4_stb;
	wire [31:0] wb_slave_4_rdt;
	wire        wb_slave_4_ack;
	wire        wb_slave_4_err;
	wire        wb_slave_4_rty;
	wire [31:0] wb_slave_5_adr;
	wire [31:0] wb_slave_5_dat;
	wire  [3:0] wb_slave_5_sel;
	wire        wb_slave_5_we;
	wire        wb_slave_5_cyc;
	wire        wb_slave_5_stb;
	wire [31:0] wb_slave_5_rdt;
	wire        wb_slave_5_ack;
	wire        wb_slave_5_err;
	wire        wb_slave_5_rty;

	wb_intercon wb_intercon0 (
		.wb_clk_i         (wb_clk),
		.wb_rst_i         (wb_rst),
		.wb_core_0_adr_i  (wb_core_0_adr),
		.wb_core_0_dat_i  (wb_core_0_dat),
		.wb_core_0_sel_i  (wb_core_0_sel),
		.wb_core_0_we_i   (wb_core_0_we),
		.wb_core_0_cyc_i  (wb_core_0_cyc),
		.wb_core_0_stb_i  (wb_core_0_stb),
		.wb_core_0_rdt_o  (wb_core_0_rdt),
		.wb_core_0_ack_o  (wb_core_0_ack),
		.wb_core_0_err_o  (wb_core_0_err),
		.wb_core_0_rty_o  (wb_core_0_rty),
		.wb_core_1_adr_i  (wb_core_1_adr),
		.wb_core_1_dat_i  (wb_core_1_dat),
		.wb_core_1_sel_i  (wb_core_1_sel),
		.wb_core_1_we_i   (wb_core_1_we),
		.wb_core_1_cyc_i  (wb_core_1_cyc),
		.wb_core_1_stb_i  (wb_core_1_stb),
		.wb_core_1_rdt_o  (wb_core_1_rdt),
		.wb_core_1_ack_o  (wb_core_1_ack),
		.wb_core_1_err_o  (wb_core_1_err),
		.wb_core_1_rty_o  (wb_core_1_rty),
		.wb_core_2_adr_i  (wb_core_2_adr),
		.wb_core_2_dat_i  (wb_core_2_dat),
		.wb_core_2_sel_i  (wb_core_2_sel),
		.wb_core_2_we_i   (wb_core_2_we),
		.wb_core_2_cyc_i  (wb_core_2_cyc),
		.wb_core_2_stb_i  (wb_core_2_stb),
		.wb_core_2_rdt_o  (wb_core_2_rdt),
		.wb_core_2_ack_o  (wb_core_2_ack),
		.wb_core_2_err_o  (wb_core_2_err),
		.wb_core_2_rty_o  (wb_core_2_rty),
		.wb_slave_0_adr_o (wb_slave_0_adr),
		.wb_slave_0_dat_o (wb_slave_0_dat),
		.wb_slave_0_sel_o (wb_slave_0_sel),
		.wb_slave_0_we_o  (wb_slave_0_we),
		.wb_slave_0_cyc_o (wb_slave_0_cyc),
		.wb_slave_0_stb_o (wb_slave_0_stb),
		.wb_slave_0_rdt_i (wb_slave_0_rdt),
		.wb_slave_0_ack_i (wb_slave_0_ack),
		.wb_slave_0_err_i (wb_slave_0_err),
		.wb_slave_0_rty_i (wb_slave_0_rty),
		.wb_slave_1_adr_o (wb_slave_1_adr),
		.wb_slave_1_dat_o (wb_slave_1_dat),
		.wb_slave_1_sel_o (wb_slave_1_sel),
		.wb_slave_1_we_o  (wb_slave_1_we),
		.wb_slave_1_cyc_o (wb_slave_1_cyc),
		.wb_slave_1_stb_o (wb_slave_1_stb),
		.wb_slave_1_rdt_i (wb_slave_1_rdt),
		.wb_slave_1_ack_i (wb_slave_1_ack),
		.wb_slave_1_err_i (wb_slave_1_err),
		.wb_slave_1_rty_i (wb_slave_1_rty),
		.wb_slave_2_adr_o (wb_slave_2_adr),
		.wb_slave_2_dat_o (wb_slave_2_dat),
		.wb_slave_2_sel_o (wb_slave_2_sel),
		.wb_slave_2_we_o  (wb_slave_2_we),
		.wb_slave_2_cyc_o (wb_slave_2_cyc),
		.wb_slave_2_stb_o (wb_slave_2_stb),
		.wb_slave_2_rdt_i (wb_slave_2_rdt),
		.wb_slave_2_ack_i (wb_slave_2_ack),
		.wb_slave_2_err_i (wb_slave_2_err),
		.wb_slave_2_rty_i (wb_slave_2_rty),
		.wb_slave_3_adr_o (wb_slave_3_adr),
		.wb_slave_3_dat_o (wb_slave_3_dat),
		.wb_slave_3_sel_o (wb_slave_3_sel),
		.wb_slave_3_we_o  (wb_slave_3_we),
		.wb_slave_3_cyc_o (wb_slave_3_cyc),
		.wb_slave_3_stb_o (wb_slave_3_stb),
		.wb_slave_3_rdt_i (wb_slave_3_rdt),
		.wb_slave_3_ack_i (wb_slave_3_ack),
		.wb_slave_3_err_i (wb_slave_3_err),
		.wb_slave_3_rty_i (wb_slave_3_rty),
		.wb_slave_4_adr_o (wb_slave_4_adr),
		.wb_slave_4_dat_o (wb_slave_4_dat),
		.wb_slave_4_sel_o (wb_slave_4_sel),
		.wb_slave_4_we_o  (wb_slave_4_we),
		.wb_slave_4_cyc_o (wb_slave_4_cyc),
		.wb_slave_4_stb_o (wb_slave_4_stb),
		.wb_slave_4_rdt_i (wb_slave_4_rdt),
		.wb_slave_4_ack_i (wb_slave_4_ack),
		.wb_slave_4_err_i (wb_slave_4_err),
		.wb_slave_4_rty_i (wb_slave_4_rty),
		.wb_slave_5_adr_o (wb_slave_5_adr),
		.wb_slave_5_dat_o (wb_slave_5_dat),
		.wb_slave_5_sel_o (wb_slave_5_sel),
		.wb_slave_5_we_o  (wb_slave_5_we),
		.wb_slave_5_cyc_o (wb_slave_5_cyc),
		.wb_slave_5_stb_o (wb_slave_5_stb),
		.wb_slave_5_rdt_i (wb_slave_5_rdt),
		.wb_slave_5_ack_i (wb_slave_5_ack),
		.wb_slave_5_err_i (wb_slave_5_err),
		.wb_slave_5_rty_i (wb_slave_5_rty)
	);

