
`ifndef AHB_SANITY_TEST_SV
`define AHB_SANITY_TEST_SV
class ahb_slave_err_data  extends ahb_slave_callback;

  function new(string name="");
   super.new(name);
  endfunction
  
  virtual function corruprt_hrdata(input [31:0] addr, ref bit [63:0] rdata);
    $display($time," : in callback");
	if (addr == 'ha8)
	  rdata = 'h12345678;
  endfunction

endclass


class ahb_sanity_test extends ahb_base_test;
	
	//-------factory registration
	`uvm_component_utils(ahb_sanity_test)
	
	//
	//ahb_mas_sanity_seqs mseqs_h;
	ahb_mas_sanity_seqs mseqs_h;
	
	ahb_slv_base_seqs #(32,64,4) sseqs_h;
	
	ahb_slave_err_data err_data;
	
	
	//-------constructor 
	function new(string name = "", uvm_component parent = null);
		super.new(name,parent);
	endfunction 
	
	function void build_phase(uvm_phase phase);
	  super.build_phase(phase);
	  err_data=new("err_data");
	  uvm_callbacks #(ahb_slv_base_seqs #(32,64,4), ahb_slave_callback)::add(null,err_data);
	endfunction
	
	task run_phase (uvm_phase phase);
	  phase.raise_objection(this, "AHB_SANITY_TEST STARTED");
	  fork 
	    begin
		  mseqs_h=ahb_mas_sanity_seqs::type_id::create("mseqs_h");
	      void'(mseqs_h.randomize() with {no_of_itr == 1;});
	      mseqs_h.start(env_h.mas_uvc.mas_agnt_h[0].mas_seqr_h);
	    end
		begin  //TODO : default sequence
		  sseqs_h=ahb_slv_base_seqs #(32,64,4)::type_id::create("sseqs_h");
	      sseqs_h.start(env_h.slv_uvc.slv_agnt_h[0].slv_seqr_h);
		end
      join_any
	  phase.drop_objection(this, "AHB_SANITY_TEST ENDED");
	  
	  phase.phase_done.set_drain_time(this,300);
	endtask
	
	
endclass : ahb_sanity_test

`endif 