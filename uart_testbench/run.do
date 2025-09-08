vlib work
vlog +incdir+C:/questasim64_10.7c/verilog_src/uvm-1.1d/src tb_uart_top.sv \
+incdir+../uart_rtl 
vsim -novopt -suppress 12110 tb_uart_top -sv_lib C:/questasim64_10.7c/uvm-1.1d/win64/uvm_dpi
add wave -position insertpoint sim:/tb_uart_top/intf/*
run -all
