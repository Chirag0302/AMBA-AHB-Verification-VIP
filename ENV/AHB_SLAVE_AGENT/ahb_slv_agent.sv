
`ifndef AHB_SLV_AGENT_SV
`define AHB_SLV_AGENT_SV

class ahb_slv_agent #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_agent;
  
  int index;

  ahb_slv_config slv_config_h;
  
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_slv_agent #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
	`uvm_field_object(slv_config_h, UVM_ALL_ON)
  `uvm_component_utils_end
  
  //virtual interface
  virtual ahb_slv_if #(AW, DW, SEL_WD) ahb_slv_vif;
  
  //handle of components and config 
  ahb_slv_driver  #(AW,DW,SEL_WD) slv_drv_h;
  ahb_slv_seqr    #(AW,DW,SEL_WD) slv_seqr_h;
  ahb_slv_monitor #(AW,DW,SEL_WD) slv_mon_h;
  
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
	 
	 //create handle of slvter config 
	 slv_config_h = ahb_slv_config::type_id::create("slv_config_h",this);
	 
	 //get slvter configuration 
	 if(!uvm_config_db #(ahb_slv_config)::get(this,"","slv_config",slv_config_h))
	   `uvm_fatal("AGENT_CONFIG_GET","Master config is not available")
	 
	 //if agent is active create driver and sequencer 
	 if(slv_config_h.is_active == UVM_ACTIVE) begin 
	   slv_drv_h = ahb_slv_driver#(AW,DW,SEL_WD)::type_id::create("slv_drv_h",this);
	   slv_drv_h.set_index(index);
	   slv_seqr_h = ahb_slv_seqr#(AW,DW,SEL_WD)::type_id::create("slv_seqr_h",this);
	   slv_seqr_h.set_index(index);
	 end 
	 
	 //create monitor 
	 slv_mon_h = ahb_slv_monitor#(AW,DW,SEL_WD)::type_id::create("slv_mon_h",this);
	 slv_mon_h.set_index(index);
	 
	 //get virtual interface 
	 if(!uvm_config_db #(virtual ahb_slv_if#(AW, DW, SEL_WD))::get(this,"","ahb_slv_vif",ahb_slv_vif))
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
	if(slv_config_h.is_active == UVM_ACTIVE) begin 
	  slv_drv_h.seq_item_port.connect(slv_seqr_h.seq_item_export); 
	  slv_drv_h.ahb_slv_vif = this.ahb_slv_vif; 
	  $display(" Inside connect %0d",index);
	  slv_mon_h.item_req_port.connect(slv_seqr_h.item_req_export);
	end 
	
	//connect slvter interface with this interface 
	slv_mon_h.ahb_slv_vif = this.ahb_slv_vif;
   endfunction
   
endclass

`endif
  