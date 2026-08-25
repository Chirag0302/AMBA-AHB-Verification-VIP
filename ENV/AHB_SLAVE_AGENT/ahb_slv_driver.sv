
`ifndef AHB_SLV_DRIVE_SV
`define AHB_SLV_DRIVE_SV

class ahb_slv_driver #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_driver #(ahb_slv_seq_item #(AW,DW,SEL_WD),ahb_slv_seq_item #(AW,DW,SEL_WD));
  
  //to indentify driver
  int index;
  
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_slv_driver #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
  
  //virtual interface
  virtual ahb_slv_if #(AW, DW, SEL_WD) ahb_slv_vif;
  
  ahb_slv_seq_item #(AW, DW, SEL_WD) addr_phase_q [$];
  ahb_slv_seq_item #(AW, DW, SEL_WD) data_phase_q [$];
  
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
   endfunction
   
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   task run_phase(uvm_phase phase);
      forever begin
	  seq_item_port.get_next_item(req);
	  $display("slave_driver");
	  req.print();
	  drive_read_data(req);
	  seq_item_port.item_done();
	  end
   endtask
   
   task drive_read_data(ahb_slv_seq_item #(AW, DW, SEL_WD) req);
     ahb_slv_vif.slv_drv_cb.Hrdata <= req.Hrdata;
   endtask
   
   
	     
endclass

`endif
  