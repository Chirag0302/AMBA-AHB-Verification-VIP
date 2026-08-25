

//virtual class ahb_slave_callback  #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_callback;
virtual class ahb_slave_callback extends uvm_callback;

  function new(string name="");
   super.new(name);
  endfunction
  
  pure virtual function corruprt_hrdata(input [31:0] addr,  ref bit [63:0] rdata);

endclass