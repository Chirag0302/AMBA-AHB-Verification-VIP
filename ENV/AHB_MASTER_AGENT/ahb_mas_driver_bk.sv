
`ifndef AHB_MAS_DRIVE_SV
`define AHB_MAS_DRIVE_SV

class ahb_mas_driver #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_driver #(ahb_mas_seq_item #(AW,DW,SEL_WD));
  
  //to indentify driver
  int index;
  
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_mas_driver #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
  
  //virtual interface
  virtual ahb_mas_if #(AW, DW, SEL_WD) ahb_mas_vif;
  
  ahb_mas_seq_item #(AW, DW, SEL_WD) addr_phase_q [$];
  ahb_mas_seq_item #(AW, DW, SEL_WD) data_phase_q [$];
  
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
      fork 
	    forever begin
	      seq_item_port.get(req);
	      req.print();
	      addr_phase_q.push_back(req);
	    end
	    
	    drive_control_inputs();
	  join
   endtask
   
   
  task drive_control_inputs();
    ahb_mas_seq_item #(AW, DW, SEL_WD) req;
	bit b2b_trans_flag=1'b1;
	
	forever begin
	  wait(addr_phase_q.size() != 0);
	  req = addr_phase_q.pop_front();
	   
	  if (b2b_trans_flag)  
	    @(ahb_mas_vif.ms_drv_cb);
		b2b_trans_flag = 'b0;
		
		ahb_mas_vif.ms_drv_cb.Hwrite <= bit'(req.kind_e);
		ahb_mas_vif.ms_drv_cb.Hsize <= $clog2(req.no_of_bytes);
		ahb_mas_vif.ms_drv_cb.Hburst <= req.Hburst;
		ahb_mas_vif.ms_drv_cb.Htrans <= NON_SEQ;	
		ahb_mas_vif.ms_drv_cb.Haddr  <= req.Haddr_q.pop_front();
		@(ahb_mas_vif.ms_drv_cb iff ahb_mas_vif.ms_drv_cb.Hready_out);
		
	   repeat(req.burst_len) begin
		  if (req.Haddr_q.size != 0) begin
		    ahb_mas_vif.ms_drv_cb.Htrans <= SEQ;
		    ahb_mas_vif.ms_drv_cb.Haddr  <= req.Haddr_q.pop_front();
		  end
		  if (req.kind_e == HWRITE) 
		    ahb_mas_vif.ms_drv_cb.Hwdata <= req.Hwdata_q.pop_front();

		  @(ahb_mas_vif.ms_drv_cb iff ahb_mas_vif.ms_drv_cb.Hready_out);
	    end
		
		if (addr_phase_q.size == 0) begin
		   b2b_trans_flag = 'b1;
           initialization();
		end
	  end
	endtask
	
	
	task initialization();
	  ahb_mas_vif.ms_drv_cb.Hwrite <= '0;
	  ahb_mas_vif.ms_drv_cb.Hsize  <= '0;
	  ahb_mas_vif.ms_drv_cb.Hburst <= '0;
	  ahb_mas_vif.ms_drv_cb.Htrans <= IDLE;
	  ahb_mas_vif.ms_drv_cb.Haddr  <= '0;
	  ahb_mas_vif.ms_drv_cb.Hwdata <= '0;
	endtask  
	  
	/*task drive_data_inputs();
     ahb_mas_seq_item #(AW, DW, SEL_WD) req;
	 
	 forever begin
	   wait(data_phase_q.size != 0);
	   
	   req = data_phase_q.pop_front();
	    @(ahb_mas_vif.ms_drv_cb);
	   for(int i=0;req.Hwdata_q.size != 0;i++) begin
		  ahb_mas_vif.ms_drv_cb.Hwdata <= req.Hwdata_q.pop_front();
		  
		  @(ahb_mas_vif.ms_drv_cb iff ahb_mas_vif.ms_drv_cb.Hready_out);
	   end
	  
	 end
	endtask*/
	     
endclass

`endif
  