
`ifndef AHB_SLV_IF_SV
`define AHB_SLV_IF_SV
`define IN_SKEW_NS 1
`define OUT_SKEW_NS 1
interface ahb_slv_if (input logic Hclk);

  parameter AW=64, 
            DW = 1024, 
			SEL_WD = 4;
			
  logic HRESETn;
  
  //Master signals
  //<discription>
  logic Hwrite;
  
  //
  logic [1:0] Htrans;
  
  //
  logic [2:0] Hsize;
  
  //
  logic [2:0] Hburst;
  
  //
  logic [(AW-1):0] Haddr;
  
  //
  logic [(DW-1):0] Hwdata;
  
  //
  logic [(DW-1):0] Hrdata;
  
  
  //Slave signals
  //
  logic Hready_out=1;
  
  //
  logic [1:0] Hresp;
  
  
  logic [((DW/8)-1):0] Hstrb;
  
  
  //decoder signals
  //
  logic [(SEL_WD-1):0] Hsel;
  
  clocking slv_drv_cb @(posedge Hclk);
    default input #`IN_SKEW_NS output #`OUT_SKEW_NS;
	
	input Hready_out, Hresp, Hstrb;
	
	input Hwrite, Htrans, Hsize, Hburst,
	       Haddr, Hwdata;
		   
    output Hrdata;
		   
  endclocking
  
  clocking slv_mon_cb @(posedge Hclk);
    default input #`IN_SKEW_NS output #`OUT_SKEW_NS;
	
	input Hready_out, Hresp, Hstrb;
	
	input Hwrite, Htrans, Hsize, Hburst,
	       Haddr, Hwdata, Hrdata, Hsel;
		   
  endclocking
		   
  modport MS_DRV_MP (input HRESETn,
                     clocking slv_drv_cb);
  
  modport MS_MON_MP (input HRESETn,
                     clocking slv_mon_cb);
					 
endinterface

`endif
	
  
  