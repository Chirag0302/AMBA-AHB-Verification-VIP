
`ifndef AHB_SANITY_SEQS_SV
`define AHB_SANITY_SEQS_SV

class ahb_mas_sanity_seqs extends ahb_mas_base_seqs #(32,64,4);
	
	//-------factory registration
	`uvm_object_utils(ahb_mas_sanity_seqs)
	
	//-------constructor 
	function new(string name = "");
		super.new(name);
	endfunction 
	
	task body ();
	  repeat(no_of_itr) 
	  begin
	     `uvm_do_with(req, {start_addr=='hAC; no_of_bytes==2; burst_type_e==WRAP;kind_e==HWRITE;})
		 wait_for_trans_done(1);
		 #50;
		 `uvm_do_with(req, {start_addr=='hAC; no_of_bytes==2; burst_type_e==WRAP;kind_e==HREAD;})
		 wait_for_trans_done(1);
	  end
	endtask  
	
endclass : ahb_mas_sanity_seqs

`endif 