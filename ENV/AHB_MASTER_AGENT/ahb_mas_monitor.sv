
`ifndef AHB_MAS_MON_SV
`define AHB_MAS_MON_SV

class ahb_mas_monitor #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_monitor;
  
  int index;
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_mas_monitor #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
    
  //handle of seq_item 
  ahb_mas_seq_item #(AW,DW,SEL_WD) mas_mon_seq_item_h;
  
  //virtual interface
  virtual ahb_mas_if #(AW, DW, SEL_WD) ahb_mas_vif;
  
  //Analysis Port  
  uvm_analysis_port #(ahb_mas_seq_item #(AW, DW, SEL_WD)) ahb_mon_ap;
  
  //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function new (string name="", uvm_component parent = null);
     super.new(name, parent);
	 ahb_mon_ap=new("ahb_mon_ap",this);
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
	 //mas_mon_seq_item_h = ahb_mas_seq_item#(AW,DW,SEL_WD)::type_id::create("mas_mon_seq_item_h");
	
   endfunction
   
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   task run_phase(uvm_phase phase);

   endtask
   
endclass

`endif
  