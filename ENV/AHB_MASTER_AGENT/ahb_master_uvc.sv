

`ifndef AHB_AGENT_UVC_SV
`define AHB_AGENT_UVC_SV

class ahb_master_uvc extends uvm_agent;
	
	//-------factory registration
	`uvm_component_utils(ahb_master_uvc)
	
	//-------component handle 
	ahb_mas_config mas_config_h [];
	ahb_mas_config mas_config_h2;
	
	ahb_env_config env_config;
	
	ahb_mas_agent #(32,64,4) mas_agnt_h[];
	ahb_mas_agent #(64,1024,4) mas_agnt_h2;
	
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
	    
		mas_config_h = new[env_config.no_of_agts];
		mas_agnt_h = new[env_config.no_of_agts];
		foreach(mas_config_h[i]) begin
		  mas_config_h[i] = ahb_mas_config::type_id::create($sformatf("mas_config_h[%0d]",i));
		  case(i)
 		   'h0 : begin
		           mas_config_h[i].is_active = UVM_ACTIVE;
				   mas_agnt_h[i] = ahb_mas_agent #(32,64,4)::type_id::create($sformatf("mas_agnt_h[%0d]",i),this); 
		         end
		   'h1 : begin
		           mas_config_h[i].is_active = UVM_PASSIVE;
				   mas_agnt_h[i] = ahb_mas_agent #(32,64,4)::type_id::create($sformatf("mas_agnt_h[%0d]",i),this); 
				 end
		  endcase
		  
		  mas_agnt_h[i].set_index(i);
		  
		  uvm_config_db #(ahb_mas_config)::set(this,$sformatf("mas_agnt_h[%0d]",i),"mas_config",mas_config_h[i]);
		end //foreach
		
		mas_config_h2 = ahb_mas_config::type_id::create("mas_config_h2");
		mas_config_h2.is_active = UVM_PASSIVE;
		mas_agnt_h2 = ahb_mas_agent #(64,1024,4)::type_id::create("mas_agnt_h2",this); 
		mas_agnt_h2.set_index(2);
		uvm_config_db #(ahb_mas_config)::set(this,"mas_agnt_h2","mas_config",mas_config_h2);
		
	endfunction 
	
endclass : ahb_master_uvc

`endif 
	
	
	

	
	
	