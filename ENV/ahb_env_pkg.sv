

`ifndef AHB_ENV_PKG_SV
`define AHB_ENV_PKG_SV

package ahb_env_pkg;

  import uvm_pkg::*;
  
  `include "uvm_macros.svh"
  
  import ahb_mas_pkg::*;
  import ahb_slv_pkg::*;
  
  `include "ahb_env_config.svh"
  
  `include "ahb_master_uvc.sv"
  `include "ahb_slave_uvc.sv"
	
  `include "ahb_env.sv"
  
endpackage

`endif



