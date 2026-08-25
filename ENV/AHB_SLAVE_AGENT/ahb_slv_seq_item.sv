
`ifndef AHB_SLV_SEQ_ITEM_SV
`define AHB_SLV_SEQ_ITEM_SV

class ahb_slv_seq_item #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequence_item ;

  //enum to set direction of trasaction
  // HWRITE : write operation
  // HREAD  : read operation
  trans_kind kind_e;
  
  //Set no_of_bytes for each transaction (i.e. 2**size)
  bit [7:0] no_of_bytes;
  
  //set type of burst i.e. SINGLE, INCR, WRAP
  burst_type burst_type_e;
  
  //totals bytes in a transfer (no_of_bytes*burst_len)
  //rand shortint unsigned total_bytes;
  
  //To set Starting address of a burst transaction
  bit [(AW-1):0] start_addr;
  
  //Contains all write data, part of current burst transfer
  bit [(DW-1):0] Hwdata_q [$];
  
  //Contains all addresses, part of current burst transfer
  bit [(AW-1):0] Haddr_q [$];
  
  //Contains all read data, part of current burst transfer
  rand bit [(DW-1):0] Hrdata;
  bit [(DW-1):0] Hrdata_q [$];
  
  //To set length of a burst transaction
  // For SINGLE it must be set to 1
  // For WRAP it must be set to 4, 8, 16
  // For INCR it must be set to 4, 8, 16, UNDEFINE
  shortint unsigned burst_len;
  
  //response
  resp_type Hresp_type_e;
  
  //slave select
  bit [(SEL_WD-1):0] Hsel;
  
  bit [((DW/8)-1):0] Hstrb_q [$];
 			 

  //Filed macros
  `uvm_object_param_utils_begin(ahb_slv_seq_item #(AW,DW,SEL_WD))
    `uvm_field_int(Hrdata, UVM_ALL_ON | UVM_HEX)
		`uvm_field_enum(trans_kind, kind_e, UVM_ALL_ON)
    `uvm_field_enum(burst_type, burst_type_e, UVM_ALL_ON)
    //`uvm_field_int(total_bytes, UVM_ALL_ON | UVM_UNSIGNED)
    `uvm_field_int(burst_len, UVM_ALL_ON | UVM_UNSIGNED)
    `uvm_field_int(no_of_bytes, UVM_ALL_ON | UVM_UNSIGNED)
    `uvm_field_int(Hsel, UVM_ALL_ON | UVM_BIN)
    `uvm_field_enum(resp_type, Hresp_type_e, UVM_ALL_ON)
    `uvm_field_int(start_addr, UVM_ALL_ON | UVM_HEX)
    `uvm_field_queue_int(Haddr_q, UVM_ALL_ON | UVM_HEX)
    `uvm_field_queue_int(Hwdata_q, UVM_ALL_ON | UVM_HEX)
    `uvm_field_queue_int(Hrdata_q, UVM_ALL_ON | UVM_HEX)
	`uvm_field_queue_int(Hstrb_q, UVM_ALL_ON | UVM_HEX)
   `uvm_object_utils_end
   
   
   //Constructor
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function new (string name="");
     super.new(name);
   endfunction
	  
endclass

`endif
			                
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  