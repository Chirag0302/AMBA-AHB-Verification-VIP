
`ifndef AHB_MAS_BASE_SEQS_SV
`define AHB_MAS_BASE_SEQS_SV

class ahb_mas_base_seqs #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequence #(ahb_mas_seq_item #(AW,DW,SEL_WD));
	
	//-------factory registration
	`uvm_object_param_utils(ahb_mas_base_seqs #(AW, DW, SEL_WD))

    ahb_mas_seq_item #(AW,DW,SEL_WD) req;

	//
	rand int no_of_itr;
	
	int cnt;
	
	constraint TRANS_CNST {soft no_of_itr == 50;}
	
	//-------constructor 
	function new(string name = "");
		super.new(name);
	endfunction 
	
	task pre_start();
	  use_response_handler(1);
	endtask
	
	task wait_for_trans_done(int no_of_itr);
	  wait (cnt == no_of_itr);
	  cnt=0;
	endtask
	
   /* task wait_for_trans_done(int no_of_itr);
	  repeat(no_of_itr)
	     get_responce(req);
	endtask*/
	
	function void response_handler(uvm_sequence_item response);
	  cnt++;
	  $display($time," : response_handler cnt %0d",cnt);
	endfunction
	
	/*task collect_response ( ahb_mas_seq_item #(AW,DW,SEL_WD) req);
	  get_responce(req);
	  cnt++;
	endtask*/
	   
	
endclass : ahb_mas_base_seqs

`endif 