TESTBENCH = Testbenches/TestBench
SRCS	  =	wb_intercon/wb_intercon.v wb_intercon/wb_intercon_top.v \
			wb_intercon/wb_arbiter.v wb_intercon/wb_mux.v \
			wb_intercon/arbiter.v wb_intercon/priority_encoder.v \
			peripherals/simple_memory_wb.v \
			wb_models/wb_slave_empty_model.v \
			wb_models/wb_slave_simplespi_model.v \
			darkriscv/darkriscv.v darkriscv/darkriscv_wb.v \

RESULT    = result
V_FLAG    = -g2012 -gverilog-ams -gassertions -gspecify -gstd-include -grelative-include \
			-gxtypes -gio-range-error -gstrict-ca-eval -gstrict-expr-width -gshared-loop-index \

#------------------------------------------------------------------------------
# You should't be changing what is below
#------------------------------------------------------------------------------
all: simulate

simulate:
	iverilog $(V_FLAG) -o $(TESTBENCH).vvp $(SRCS) $(TESTBENCH).v
	vvp $(TESTBENCH).vvp > $(TESTBENCH)_log.txt
	
