

`ifndef AHB_TEST_PKG_SV
`define AHB_TEST_PKG_SV

package ahb_test_pkg;


  import uvm_pkg::*;
  
  `include "uvm_macros.svh"
  
  import ahb_env_pkg::*;
  import ahb_mas_pkg::*;
  import ahb_slv_pkg::*;
  `include "ahb_base_test.sv"
  
  //sanity test
  `include "ahb_mas_sanity_seqs.sv"
  `include "ahb_slv_sanity_seqs.sv"
  `include "ahb_sanity_test.sv"
  
endpackage

`endif