

virtual class ahb_slave_cb  #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_callback;

  function new(string name="");
   super.new(name);
  endfunction
  
  pure virtual function corruprt_hrdata(ahb_slv_seq_item #(AW,DW,SEL_WD) req, output [(DW-1):0] rdata);
