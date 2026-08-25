
`ifndef AHB_MAS_AGENT_SV
`define AHB_MAS_AGENT_SV

class ahb_mas_agent #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_agent;
  
  int index;
  
  ahb_mas_config mas_config_h;
  
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_mas_agent #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
	`uvm_field_object(mas_config_h, UVM_ALL_ON)
  `uvm_component_utils_end
  
  //virtual interface
  virtual ahb_mas_if #(AW, DW, SEL_WD) ahb_mas_vif;
  
  //handle of components and config 
  ahb_mas_driver  #(AW,DW,SEL_WD) mas_drv_h;
  ahb_mas_seqr    #(AW,DW,SEL_WD) mas_seqr_h;
  ahb_mas_monitor #(AW,DW,SEL_WD) mas_mon_h;
  
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function new (string name="", uvm_component parent = null);
     super.new(name, parent);
   endfunction
  
      //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void set_index(int index);
     this.index = index;
   endfunction
   
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
	 
	 //create handle of master config 
	 mas_config_h = ahb_mas_config::type_id::create("mas_config_h",this);
	 
	 //get master configuration 
	 if(!uvm_config_db #(ahb_mas_config)::get(this,"","mas_config",mas_config_h))
	   `uvm_fatal("AGENT_CONFIG_GET","Master config is not available")
	 
	 //if agent is active create driver and sequencer 
	 if(mas_config_h.is_active == UVM_ACTIVE) begin 
	   mas_drv_h = ahb_mas_driver#(AW,DW,SEL_WD)::type_id::create("mas_drv_h",this);
	   mas_drv_h.set_index(index);
	   mas_seqr_h = ahb_mas_seqr#(AW,DW,SEL_WD)::type_id::create("mas_seqr_h",this);
	   mas_seqr_h.set_index(index);
	 end 
	 
	 //create monitor 
	 mas_mon_h = ahb_mas_monitor#(AW,DW,SEL_WD)::type_id::create("mas_mon_h",this);
	 mas_mon_h.set_index(index);
	 
	 //get virtual interface 
	 if(!uvm_config_db #(virtual ahb_mas_if#(AW, DW, SEL_WD))::get(this,"","ahb_mas_vif",ahb_mas_vif))
	   `uvm_fatal("AGNET_VIRTUAL_INTERFACE","Master Interface is not available")
	 
   endfunction
   
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void connect_phase (uvm_phase phase);
	super.connect_phase(phase);
	
	//if agent is active connect driver port and sequencer export 
	//and connect driver interface with this interface 
	if(mas_config_h.is_active == UVM_ACTIVE) begin 
	  mas_drv_h.seq_item_port.connect(mas_seqr_h.seq_item_export); 
	  mas_drv_h.ahb_mas_vif = this.ahb_mas_vif; 
	  $display(" Inside connect %0d",index);
	end 
	
	//connect master interface with this interface 
	mas_mon_h.ahb_mas_vif = this.ahb_mas_vif;
   endfunction
   
endclass

`endif
  