
`ifndef AHB_MAS_SEQ_ITEM_SV
`define AHB_MAS_SEQ_ITEM_SV

class ahb_mas_seq_item #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_sequence_item ;

  //enum to set direction of trasaction
  // HWRITE : write operation
  // HREAD  : read operation
  rand trans_kind kind_e;
  
  //Set no_of_bytes for each transaction (i.e. 2**size)
  rand bit [7:0] no_of_bytes;
  
  //set type of burst i.e. SINGLE, INCR, WRAP
  rand burst_type burst_type_e;
  
  //totals bytes in a transfer (no_of_bytes*burst_len)
  //rand shortint unsigned total_bytes;
  
  //To set Starting address of a burst transaction
  rand bit [(AW-1):0] start_addr;
  
  //Contains all write data, part of current burst transfer
  rand bit [(DW-1):0] Hwdata_q [$];
  
  //Contains all addresses, part of current burst transfer
  bit [(AW-1):0] Haddr_q [$];
  
  //Contains all read data, part of current burst transfer
  bit [(DW-1):0] Hrdata_q [$];
  
  //To set length of a burst transaction
  // For SINGLE it must be set to 1
  // For WRAP it must be set to 4, 8, 16
  // For INCR it must be set to 4, 8, 16, UNDEFINE
  rand shortint unsigned burst_len;
  
  //response
  resp_type Hresp_type_e;
  
  //slave select
  bit [(SEL_WD-1):0] Hsel;
  
  bit [((DW/8)-1):0] Hstrb_q [$];
  
  //Default constraint
  //<discription>
  /*constraint BURST_LEN_CNST {solve burst_type_e before total_bytes;
                            solve burst_type_e before no_of_bytes;
                            if (burst_type_e == SINGLE) {
                               (total_bytes/no_of_bytes) == 1;
			                }
			                else if (burst_type_e == WRAP) {
                               (total_bytes/no_of_bytes) inside {4,8,16};
			                }
			                //else if (burst_type_e == INCR) {
                            //   (total_bytes/no_of_bytes) inside {[4,8,16,incr_define_len]};
			                //}
			                }*/
  constraint BURST_LEN_CNST {solve burst_type_e before burst_len;
                            if (burst_type_e == SINGLE) {
                               burst_len == 1;
			                }
			                else if (burst_type_e == WRAP) {
                               burst_len inside {4,8,16};
			                }
			                else if (burst_type_e == INCR) {
                               burst_len inside {4,8,16};
			                }
			                }
  //<discription>					
  /*constraint HWDATA_CNST {
                          solve total_bytes before Hwdata_q.size;
                          solve no_of_bytes before Hwdata_q.size;
                          Hwdata_q.size == (total_bytes/no_of_bytes);
						 }	*/
	constraint HWDATA_CNST {
                          solve burst_len before Hwdata_q.size;
                          Hwdata_q.size == burst_len;
						 }					 

  //Filed macros
  `uvm_object_param_utils_begin(ahb_mas_seq_item #(AW,DW,SEL_WD))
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
    `uvm_field_queue_int(Hstrb_q, UVM_ALL_ON | UVM_BIN)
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
   
   function void post_randomize();
     burst_calc();
	 Hburst_calc();
	 storb_calc();
   endfunction
   
   
  //burst addresses calculation
  function void burst_calc();
    bit [(AW-1):0] lwb, uwb;
    bit [(AW-1):0] haddr;
	shortint unsigned total_bytes;
	
	total_bytes = no_of_bytes*burst_len;
	lwb = int'(start_addr/total_bytes) * total_bytes;
	uwb = lwb + total_bytes;
	
	haddr = start_addr;
	Haddr_q.push_back(haddr);
	
	repeat(burst_len-1) begin
	  haddr += no_of_bytes;
	  if ((burst_type_e == WRAP) && (haddr == uwb)) haddr = lwb;
	  Haddr_q.push_back(haddr);
	end
  endfunction
  
  bit [2:0] Hburst;
  
  function void Hburst_calc();
    case(burst_type_e)
	  SINGLE : Hburst = 0;
	  
	  INCR : case(burst_len)
			 4: Hburst = 3;
			 8: Hburst = 5;
			 16:Hburst = 7;
			 endcase
			 
	  WRAP : case(burst_len)
			 4: Hburst = 2;
			 8: Hburst = 4;
			 16:Hburst = 6;
			 endcase
			 
	  default: Hburst = 0;
	endcase
  endfunction
  
  function void storb_calc();
    int j;
    bit [((DW/8)-1):0] start_lan;
    //{>>{Hstrb_q}} = ;
    repeat(burst_len) Hstrb_q.push_back(0);
    start_lan = start_addr%8;
    j = start_lan% no_of_bytes;
    foreach(Hstrb_q[k]) begin
      for(int i=j; i<no_of_bytes; i++) begin
        Hstrb_q[k][start_lan] = 1'b1;
        start_lan++;
        if (start_lan == ((DW/8))) start_lan=0;
        j=0;
      end
    end
  endfunction
	  
endclass

`endif
			                
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  