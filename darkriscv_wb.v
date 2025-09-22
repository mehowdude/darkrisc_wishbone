module darkriscv_wb #(
    parameter [31:0] CPTR = 0,
    parameter [ 0:0] RV32E = 1,
    parameter [31:0] RESETPC = 32'd0
)(
	input               clk_i,
    input               rst_i,
    /* Wishbone Interface */
    output reg [31:0]   adr_o,
    output reg [31:0]   dat_o,
    input      [31:0]   dat_i,
    output reg          we_o,
    output reg [3:0]    sel_o,
    output reg          cyc_o,
    output reg          stb_o,
    input               ack_i,
    input               err_i,
    input               rty_i,
	/* IRQ Interface */
	input               irq
);
    
    /* error - logic should be done for err_i and  rty_i */
    wire BERR = 0;
    /* off if write data operation */
    wire DRW;
    /* write data operation */
    wire DWR;
    /* read data operation */
    wire DRD; 
    /* operation on this address */
    wire DAS;
    /* data length */
    wire [2:0] DLEN;
    /* stall darkriscv until acknowledgement */
    wire HLT = (rst_i) ? 0 : ~ack_i; 

    /* instruction address and input */
    wire [31:0] IADDR;
    reg [31:0]  IDATA;

    /* data address and input */
    wire [31:0] DADDR;
    wire [31:0] DATAI;
    wire [31:0] DATAO;

    /*** darkriscv core ***/    
    darkriscv #(
        .CPTR(0),
        .RV32E(1),
        .RESETPC(32'd0)
    ) core0 (
        .CLK    (clk_i),
        .RES    (rst_i),
        .HLT    (HLT),
        .IRQ    (irq),
        .IDATA  (IDATA),
        .IADDR  (IADDR),
        .DADDR  (DADDR),
        .DATAI  (DATAI),
        .DATAO  (DATAO),
        .DLEN   (DLEN),
        .DRW    (DRW),
        .DWR    (DWR),
        .DRD    (DRD),
        .DAS    (DAS),
        .BERR   (BERR)
    );
    
    /* operation on data */
    wire data_write = DWR & DAS & !DRW;
    wire data_read = DRD & DAS & DRW;
    wire data_operation = data_write | data_read;

    /* data input */
    reg [31:0] XATAI;

    /* data length */
    wire [3:0] XBE = DLEN[0] ? ((DADDR[1:0] == 3) ? 4'b1000 :       // 8-bit
                                (DADDR[1:0] == 2) ? 4'b0100 :
                                (DADDR[1:0] == 1) ? 4'b0010 :
                                                   4'b0001) :

                    DLEN[1] ?   ((DADDR[1] == 1) ? 4'b1100 :          // 16-bit
                                                  4'b0011) :
                                                    4'b1111;          // 32-bit

     /* data output */
    wire [31:0] XATAO = DLEN[0] ?   ((DADDR[1:0] == 3) ? {DATAO[7:0], 24'd0} :
                                    (DADDR[1:0] == 2) ? {8'd0, DATAO[7:0], 16'd0} :
                                    (DADDR[1:0] == 1) ? {16'd0, DATAO[7:0], 8'd0} :
                                    {24'd0, DATAO[7:0]}):

                        DLEN[1] ?   ((DADDR[1] == 1) ? {DATAO[15:0], 16'd0} :
                                    {16'd0, DATAO[15:0]}) : DATAO;

     /* data input */
    assign DATAI = DLEN[0] ?    ((DADDR[1:0] == 3) ? XATAI[31:24] :
                                (DADDR[1:0] == 2) ? XATAI[23:16] :
                                (DADDR[1:0] == 1) ? XATAI[15:8] :
                                                    XATAI[7:0]):

                    DLEN[1] ? (DADDR[1] == 1) ? XATAI[31:16] :
                                                XATAI[15:0] :
                                                XATAI;

    /* Wishbone States */
    localparam IDLE = 2'b00;
    localparam WBDATA = 2'b01;
    localparam WBINST = 2'b10;
    
	reg [1:0] state;

    /*** Main Logic for DarkRISCV to use Wishbone Interface ***/
    always @(posedge clk_i) begin
		if (rst_i) begin
            adr_o <= 32'd0;
            dat_o <= 32'd0;
            we_o  <= 0;
            sel_o <= 4'd0;
            stb_o <= 1'b0;
            cyc_o <= 1'b0;
            state <= IDLE;
            XATAI <= 32'd0;
            IDATA <= 32'd0;
	    end 
        else begin
			case (state)
				IDLE: begin
                    if (data_operation) begin
                        adr_o <= DADDR;
                        dat_o <= XATAO;
                        we_o  <= data_write;
                        sel_o <= XBE;
                        stb_o <= 1'b1;
                        cyc_o <= 1'b1;
                        state <= WBDATA;
                        XATAI <= 32'd0;
                        IDATA <= 32'd0;
                    end
                    else begin
                        adr_o <= IADDR;
                        dat_o <= 32'd0;
                        we_o  <= 1'b0;
                        sel_o <= 4'd0;
                        stb_o <= 1'b1;
                        cyc_o <= 1'b1;
                        state <= WBINST;
                        XATAI <= 32'd0;
                        IDATA <= 32'd0;
                    end
				end
				WBDATA:begin
					if (ack_i) begin
                        adr_o <= 32'd0;
                        dat_o <= 32'd0;
                        we_o  <= 1'b0;
                        sel_o <= 4'd0;
                        stb_o <= 1'b0;
                        cyc_o <= 1'b0;
                        state <= IDLE;
                        XATAI <= dat_i;
                        IDATA <= 32'd0;
					end
				end
                WBINST:begin
					if (ack_i) begin
                        adr_o <= 32'd0;
                        dat_o <= 32'd0;
                        we_o  <= 1'b0;
                        sel_o <= 4'd0;
                        stb_o <= 1'b0;
                        cyc_o <= 1'b0;
                        state <= IDLE;
                        XATAI <= 32'd0;
                        IDATA <= dat_i;
					end
				end
                default: state <= IDLE;
			endcase
		end
	end

endmodule