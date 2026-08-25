
`ifndef AHB_MAS_SEQR_SV
`define AHB_MAS_SEQR_SV

class ahb_mas_seqr #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequencer #(ahb_mas_seq_item #(AW,DW,SEL_WD));
	
	 int index;
	 
	// Factory registeration
  `uvm_component_param_utils_begin(ahb_mas_seqr #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
  
	//////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
	function new (string name = "", uvm_component parent = null);
		super.new(name,parent);
	endfunction
	
     //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function void set_index(int index);
     this.index = index;
   endfunction
   
   function void connect_phase(uvm_phase phase);
     super.connect_phase(phase);
   endfunction

endclass

`endif
