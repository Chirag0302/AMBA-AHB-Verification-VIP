
`ifndef AHB_BASE_TEST_SV
`define AHB_BASE_TEST_SV

class ahb_base_test extends uvm_test;
	
	//-------factory registration
	`uvm_component_utils(ahb_base_test)
	
	//------- AHB ENVIRONMENT
	ahb_env env_h;
	
	
	//-------constructor 
	function new(string name = "", uvm_component parent = null);
		super.new(name,parent);
	endfunction 
	
	
	function void end_of_elaboration_phase (uvm_phase phase);
	   uvm_top.print_topology();
	endfunction
	
	//////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void build_phase (uvm_phase phase);
	  env_h=ahb_env::type_id::create("env_h",this);
   endfunction 
	
endclass : ahb_base_test

`endif 