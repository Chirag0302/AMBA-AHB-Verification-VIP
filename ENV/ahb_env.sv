

`ifndef AHB_ENV_SV
`define AHB_ENV_SV

class ahb_env extends uvm_env;
	
	//-------factory registration
	`uvm_component_utils(ahb_env)
	
	// ------  ENV CONFIG
	ahb_env_config env_config;
	
	//------- AHB Master UVC
	ahb_master_uvc mas_uvc;
	ahb_slave_uvc  slv_uvc;
	
	
	//-------constructor 
	function new(string name = "", uvm_component parent = null);
		super.new(name,parent);
	endfunction 
	
	//////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void build_phase (uvm_phase phase);
	  env_config=ahb_env_config::type_id::create("env_config");
	  env_config.no_of_agts = 2;
	  
	  uvm_config_db #(ahb_env_config)::set(this,"*","env_config",env_config);
	   
	  mas_uvc=ahb_master_uvc::type_id::create("mas_uvc",this);
	  slv_uvc=ahb_slave_uvc::type_id::create("slv_uvc",this);
	  
   endfunction 
	
endclass : ahb_env

`endif 
	
	
	

	
	
	