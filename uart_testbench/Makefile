#### create make file
QUESTA_PATH = /mnt/c/questasim64_10.7c/win64

VLOG = $(QUESTA_PATH)/vlog.exe
VSIM = $(QUESTA_PATH)/vsim.exe
VLIB = $(QUESTA_PATH)/vlib.exe

UVM_LIB_DIR = /mnt/c/questasim64_10.7c/verilog_src/uvm-1.2

UVM_INCLUDE = +incdir+$(UVM_LIB_DIR)

TEST_DIR = ./uart_testbench
WORK_DIR = work
LOG_DIR  = logs

TESTCASES_FILE = testcases.txt

TESTBENCH = $(TEST_DIR)/tb_uart_top.sv

INC = +incdir+$(TEST_DIR)

TOP_MODULE = tb_uart_top

VSIM_OPT =+access =T -sva -sv_seed random 

compile:
	@echo "Creating work library..."
	@mkdir -p $(WORK_DIR)
	$(VLIB) $(WORK_DIR)
	@echo "compiling testbench files..."
	$(VLOG) -work $(WORK_DIR) $(UVM_INCLUDE) $(TESTBENCH)

