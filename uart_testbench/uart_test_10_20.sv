`timescale 1 ps/ 1 ps
  
  class uart_test_10_20 extends uvm_test;
  
    `uvm_component_utils(uart_test_10_20)
    
    uart_env env;
    
    function new(string name = "", uvm_component parent);
      super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
      env = uart_env::type_id::create("env", this);
    endfunction
    
    	function void end_of_elaboration_phase(uvm_phase phase);
			`uvm_info(get_type_name(), this.sprint(), UVM_NONE)
			`uvm_info(get_type_name(), this.sprint(), UVM_NONE)
		endfunction
    
    task run_phase(uvm_phase phase);
      uart_sequence_10_20 seq;
      seq = uart_sequence_10_20::type_id::create("seq");
      if( !seq.randomize() ) 
        `uvm_error(get_type_name(),"Randomize failed")
      seq.starting_phase = phase;
      seq.start( env.agent.seqr );
    endtask
     
  endclass: uart_test_10_20

