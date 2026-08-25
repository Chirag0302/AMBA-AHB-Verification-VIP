
`ifndef AHB_SLV_MON_SV
`define AHB_SLV_MON_SV

class ahb_slv_monitor #(int AW=64, DW = 1024, SEL_WD = 4) extends uvm_monitor;
  
  int index;
  //Factory Registration
  `uvm_component_param_utils_begin(ahb_slv_monitor #(AW,DW,SEL_WD))
	`uvm_field_int(index, UVM_ALL_ON| UVM_DEC)
  `uvm_component_utils_end
    
  //handle of seq_item 
  ahb_slv_seq_item #(AW,DW,SEL_WD) item_collected[];
  
  //virtual interface
  virtual ahb_slv_if #(AW, DW, SEL_WD) ahb_slv_vif;
  
  //Analysis Port  
  uvm_analysis_port #(ahb_slv_seq_item #(AW, DW, SEL_WD)) item_req_port;
  
  int pkt_num = -1;
  int pkt_num1;
  
  //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   function new (string name="", uvm_component parent = null);
     super.new(name, parent);
	 item_req_port=new("item_req_port",this);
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
	 //slv_mon_seq_item_h = ahb_slv_seq_item#(AW,DW,SEL_WD)::type_id::create("slv_mon_seq_item_h");
	
   endfunction
   
   //////////////////////////////////////////
   // Name        :
   // Arguments   :
   // Discription :
   ///////////////////////////////////////////
   task run_phase(uvm_phase phase);
      monitor();
   endtask
   
     shortint trans_count; 
  task monitor();

    fork 
	  forever begin : address_phase
	    @(ahb_slv_vif.slv_mon_cb iff ahb_slv_vif.slv_mon_cb.Hready_out);
		if (ahb_slv_vif.slv_mon_cb.Htrans == NON_SEQ || ahb_slv_vif.slv_mon_cb.Htrans == SEQ) begin
		  if (ahb_slv_vif.slv_mon_cb.Htrans == NON_SEQ) begin
		    pkt_num++;
		    if(pkt_num != 0)begin
			  item_collected = new [pkt_num + 1] (item_collected);
		    end
		    else
			  item_collected = new [1];
			  
	  	    item_collected[pkt_num]=ahb_slv_seq_item #(AW,DW,SEL_WD)::type_id::create("item_collected[pkt_num]");          
		    item_collected[pkt_num].start_addr = ahb_slv_vif.slv_mon_cb.Haddr;
		    item_collected[pkt_num].kind_e = trans_kind'(ahb_slv_vif.slv_mon_cb.Hwrite);
	  	    Hburst_calc(ahb_slv_vif.slv_mon_cb.Hburst);
	  	    item_collected[pkt_num].no_of_bytes = 2**ahb_slv_vif.slv_mon_cb.Hsize;
	  	    item_collected[pkt_num].Hsel = 2**ahb_slv_vif.slv_mon_cb.Hsel;	  
		  end
	  	  //item_collected[pkt_num].Hresp_type_e = resp_type'(ahb_slv_vif.slv_mon_cb.Hresp);   
	  	  item_collected[pkt_num].Haddr_q.push_back(ahb_slv_vif.slv_mon_cb.Haddr);
		  if (item_collected[pkt_num].kind_e == HREAD) begin
		    item_req_port.write(item_collected[pkt_num]);
		    `uvm_info(get_name(),$sformatf("address_phase transaction = %s",item_collected[pkt_num].sprint()), UVM_DEBUG)
		  end
	    end
	  end : address_phase
	  forever begin : data_phase
	    wait (trans_count!=0);
		trans_count--;
	    @(ahb_slv_vif.slv_mon_cb iff ahb_slv_vif.slv_mon_cb.Hready_out);
		pkt_num1 = pkt_num;
	    if (item_collected[pkt_num1].kind_e == HWRITE) begin
		  item_collected[pkt_num1].Hwdata_q.push_back(ahb_slv_vif.slv_mon_cb.Hwdata);
		  item_collected[pkt_num1].Hstrb_q.push_back(ahb_slv_vif.slv_mon_cb.Hstrb);
		  `uvm_info(get_name(),$sformatf("data_phase transaction = %s",item_collected[pkt_num1].sprint()), UVM_DEBUG)
		  item_req_port.write(item_collected[pkt_num1]);
		end
	  end : data_phase
	join
	endtask 
	   
	   
	
	function void Hburst_calc(bit [2:0] Hburst);
      case(Hburst)
	    0     : begin 
	              item_collected[pkt_num].burst_type_e = SINGLE; 
                  item_collected[pkt_num].burst_len=1;
				  		  trans_count=1;
	  		  end
	    3,5,7 : begin 
	              item_collected[pkt_num].burst_type_e = INCR;	
                  item_collected[pkt_num].burst_len=2**((Hburst+1)/2);
				  trans_count=2**((Hburst+1)/2);
				end
	    2,4,6 : begin 
	              item_collected[pkt_num].burst_type_e = WRAP;
	              item_collected[pkt_num].burst_len=2**((Hburst/2)+1);	
				  trans_count=2**((Hburst/2)+1);
	  		  end
	  endcase
  endfunction
   
endclass

`endif
  