
`ifndef AHB_SLV_BASE_SEQS_SV
`define AHB_SLV_BASE_SEQS_SV

class ahb_slv_base_seqs #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequence #(ahb_slv_seq_item #(AW,DW,SEL_WD));
	
	//-------factory registration
	`uvm_object_param_utils(ahb_slv_base_seqs #(AW, DW, SEL_WD))
	`uvm_register_cb(ahb_slv_base_seqs #(AW,DW,SEL_WD),ahb_slave_callback)

    ahb_slv_seq_item #(AW,DW,SEL_WD) req;
    ahb_slv_seq_item #(AW,DW,SEL_WD) trans_h;

   `uvm_declare_p_sequencer(ahb_slv_seqr #(AW,DW,SEL_WD))
   
   bit [7:0] slv_mem [int];
   bit [((DW/8)-1):0] strb_q [$];
   
	  bit [(DW-1):0] rdata;
	
	//-------constructor 
	function new(string name = "");
		super.new(name);
	endfunction 
	
	//virtual function corruprt_hrdata(ahb_slv_seq_item #(AW,DW,SEL_WD) req, output [(DW-1):0] rdata);
    //endfunction	  
	
	protected virtual task collect_data_from_req_fifo(ref ahb_slv_seq_item #(AW,DW,SEL_WD) req);
	   p_sequencer.item_req_fifo.get(req);
	endtask
	
	
	
	protected virtual task start_slv_seqs(bit [(DW-1):0] rdata);
	   `uvm_do_with(trans_h, {Hrdata == rdata;})
	endtask
	
	virtual task slv_mem_impl();
      int i,m;
	  	m=0;
	    if (req.kind_e == HWRITE) begin
		  for (int j=0;j<$size(req.Hstrb_q[i]);j++) begin
		    if (req.Hstrb_q[i][j]) begin
			  slv_mem[req.Haddr_q[i]+m] = req.Hwdata_q[i][j*8 +: 8];
			  m++;
			end
	      end
	    end   
		else begin
		  rdata=0;
		  if (i==0) storb_calc(req.start_addr,req.burst_len,req.no_of_bytes);
		   for (int j=0;j<$size(strb_q[i]);j++) begin 
		     if (strb_q[i][j]) begin
			   if (slv_mem.exists(req.Haddr_q[i]+m))
			     rdata[j*8 +: 8] = slv_mem[req.Haddr_q[i]+m];
				 
			   //else //TODO message with severity
			   $display("rdata = %h",rdata);
			   m++;
		     end
		   end
		     //corruprt_hrdata(req,rdata);
			 `uvm_do_callbacks(ahb_slv_base_seqs #(AW,DW,SEL_WD),ahb_slave_callback, corruprt_hrdata(req.Haddr_q[i],rdata))
		end  //else
		i++;
		if (i == req.burst_len) i=0;
		foreach(slv_mem[k]) $display("slv_mem[%0h] = %h",k,slv_mem[k]);
    endtask

	task body();

	  forever begin
	    collect_data_from_req_fifo(req);
		`uvm_info(get_name(),$sformatf("slave_sequence_rcvd transaction = %s",req.sprint()), UVM_LOW)
        slv_mem_impl();	 
	    start_slv_seqs(rdata);
	  end
	endtask
	
  
  function void storb_calc(bit [(AW-1):0] start_addr, shortint unsigned  burst_len, bit [7:0]  no_of_bytes);
    int j;
    bit [((DW/8)-1):0] start_lan;
    //{>>{strb_q}} = ;
    repeat(burst_len) strb_q.push_back(0);
    start_lan = start_addr%8;
    j = start_lan% no_of_bytes;
    foreach(strb_q[k]) begin
      for(int i=j; i<no_of_bytes; i++) begin
        strb_q[k][start_lan] = 1'b1;
        start_lan++;
        if (start_lan == ((DW/8))) start_lan=0;
        j=0;
      end
    end
	foreach(strb_q[i]) $display("strb_q[%0d]=%b",i,strb_q[i]);
  endfunction
	
	
	   
endclass : ahb_slv_base_seqs

`endif 