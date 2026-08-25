
`ifndef AHB_SLV_AGENT_UVC_SV
`define AHB_SLV_AGENT_UVC_SV

class ahb_slave_uvc extends uvm_agent;
	
	//-------factory registration
	`uvm_component_utils(ahb_slave_uvc)
	
	//-------component handle 
	ahb_slv_config slv_config_h [];
	ahb_slv_config slv_config_h2;
	
	ahb_env_config env_config;
	
	ahb_slv_agent #(32,64,4) slv_agnt_h[];
	ahb_slv_agent #(64,1024,4) slv_agnt_h2;
	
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
		super.build_phase(phase);
		
	    //get environment configuration 
	    if (!uvm_config_db #(ahb_env_config)::get(this,"","env_config",env_config))
	      `uvm_fatal("ENV_CONFIG_GET","ENV config is not available")
	    
		slv_config_h = new[env_config.no_of_agts];
		slv_agnt_h = new[env_config.no_of_agts];
		foreach(slv_config_h[i]) begin
		  slv_config_h[i] = ahb_slv_config::type_id::create($sformatf("slv_config_h[%0d]",i));
		  case(i)
 		   'h0 : begin
		           slv_config_h[i].is_active = UVM_ACTIVE;
				   slv_agnt_h[i] = ahb_slv_agent #(32,64,4)::type_id::create($sformatf("slv_agnt_h[%0d]",i),this); 
		         end
		   'h1 : begin
		           slv_config_h[i].is_active = UVM_PASSIVE;
				   slv_agnt_h[i] = ahb_slv_agent #(32,64,4)::type_id::create($sformatf("slv_agnt_h[%0d]",i),this); 
				 end
		  endcase
		  
		  slv_agnt_h[i].set_index(i);
		  
		  uvm_config_db #(ahb_slv_config)::set(this,$sformatf("slv_agnt_h[%0d]",i),"slv_config",slv_config_h[i]);
		end //foreach
		
		slv_config_h2 = ahb_slv_config::type_id::create("slv_config_h2");
		slv_config_h2.is_active = UVM_PASSIVE;
		slv_agnt_h2 = ahb_slv_agent #(64,1024,4)::type_id::create("slv_agnt_h2",this); 
		slv_agnt_h2.set_index(2);
		uvm_config_db #(ahb_slv_config)::set(this,"slv_agnt_h2","slv_config",slv_config_h2);
		
	endfunction 
	
endclass : ahb_slave_uvc

`endif 
	
	
	

	
	
	