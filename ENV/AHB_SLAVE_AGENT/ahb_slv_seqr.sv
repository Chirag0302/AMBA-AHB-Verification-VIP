
`ifndef AHB_SLV_SEQR_SV
`define AHB_SLV_SEQR_SV

class ahb_slv_seqr #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequencer #(ahb_slv_seq_item #(AW,DW,SEL_WD));
	
	 int index;
	 
	 uvm_analysis_export #(ahb_slv_seq_item #(AW,DW,SEL_WD)) item_req_export;
	 
	 uvm_tlm_analysis_fifo  #(ahb_slv_seq_item #(AW,DW,SEL_WD)) item_req_fifo;
	 
	// Factory registeration
  `uvm_component_param_utils_begin(ahb_slv_seqr #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
  
	//////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
	function new (string name = "", uvm_component parent = null);
		super.new(name,parent);
		item_req_export=new("item_req_export",this);
		item_req_fifo=new("item_req_fifo",this);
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
	 item_req_export.connect(item_req_fifo.analysis_export);
   endfunction

endclass

`endif
