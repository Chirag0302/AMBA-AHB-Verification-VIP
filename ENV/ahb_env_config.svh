
`ifndef AHB_ENV_CONFIG_SVH
`define AHB_ENV_CONFIG_SVH

class ahb_env_config extends uvm_object;
   
   //To set No of AHB Master Agent
   int no_of_agts=1;   
  
  //Factory Registeration
  `uvm_object_utils_begin(ahb_env_config)
  `uvm_field_int(no_of_agts, UVM_ALL_ON | UVM_DEC)
  `uvm_object_utils_end
  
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