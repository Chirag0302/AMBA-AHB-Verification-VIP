module ahb_tb_top();

 import uvm_pkg::*;

 import ahb_test_pkg::*;

 bit clk;
 
 always #5 clk = ~clk;
 
 //insterface instance
 ahb_mas_if #(32,64,4) ahb_mas_vif_0 (clk);
 ahb_slv_if #(32,64,4) ahb_slv_vif_0 (clk);
 
 ahb_mas_if #(32,64,4) ahb_mas_vif_1 (clk);
 ahb_slv_if #(32,64,4) ahb_slv_vif_1 (clk);
 ahb_mas_if #(64,1024,4) ahb_mas_vif_2 (clk);
 ahb_slv_if #(64,1024,4) ahb_slv_vif_2 (clk);
 
 `ifdef LOOP_BACK

 assign ahb_slv_vif_0.Hwrite     =    ahb_mas_vif_0.Hwrite;      
 assign ahb_slv_vif_0.Htrans     =    ahb_mas_vif_0.Htrans;
 assign ahb_slv_vif_0.Hsize      =    ahb_mas_vif_0.Hsize;
 assign ahb_slv_vif_0.Hburst     =    ahb_mas_vif_0.Hburst;
 assign ahb_slv_vif_0.Haddr      =    ahb_mas_vif_0.Haddr;
 assign ahb_slv_vif_0.Hwdata     =    ahb_mas_vif_0.Hwdata;
 assign ahb_slv_vif_0.Hstrb      =    ahb_mas_vif_0.Hstrb;
 assign ahb_mas_vif_0.Hready_out =    ahb_slv_vif_0.Hready_out;
 assign ahb_mas_vif_0.Hresp      =    ahb_slv_vif_0.Hresp;
 assign ahb_mas_vif_0.Hrdata     =    ahb_slv_vif_0.Hrdata;
 assign ahb_slv_vif_0.Hsel       =    ahb_mas_vif_0.Hsel;
 
 `endif
 
 initial begin
   uvm_config_db #(virtual ahb_mas_if  #(32,64,4))::set(uvm_root::get(),"uvm_test_top.env_h.mas_uvc.mas_agnt_h[0]","ahb_mas_vif",ahb_mas_vif_0);
   uvm_config_db #(virtual ahb_slv_if  #(32,64,4))::set(uvm_root::get(),"uvm_test_top.env_h.slv_uvc.slv_agnt_h[0]","ahb_slv_vif",ahb_slv_vif_0);
   uvm_config_db #(virtual ahb_mas_if  #(32,64,4))::set(uvm_root::get(),"uvm_test_top.env_h.mas_uvc.mas_agnt_h[1]","ahb_mas_vif",ahb_mas_vif_1);
   uvm_config_db #(virtual ahb_slv_if  #(32,64,4))::set(uvm_root::get(),"uvm_test_top.env_h.slv_uvc.slv_agnt_h[1]","ahb_slv_vif",ahb_slv_vif_1);
   uvm_config_db #(virtual ahb_mas_if  #(64,1024,4))::set(uvm_root::get(),"uvm_test_top.env_h.mas_uvc.mas_agnt_h2","ahb_mas_vif",ahb_mas_vif_2);
   uvm_config_db #(virtual ahb_slv_if  #(64,1024,4))::set(uvm_root::get(),"uvm_test_top.env_h.slv_uvc.slv_agnt_h2","ahb_slv_vif",ahb_slv_vif_2);
   run_test();
 end
 
 endmodule
 
 
 
 