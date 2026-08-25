
#set MAS_PKG "../ENV/AHB_MASTER_AGENT/ahb_mas_pkg.sv"
#set ENV_PKG "../ENV/ahb_env_pkg.sv"
#set TEST_PKG "../TEST/ahb_test_pkg.sv"
#set TOP_TB "../TOP/ahb_tb_top.sv"
#set TOP_MODULE_NAME "ahb_tb_top"
#set AGENT_DIR "+incdir+../ENV/AHB_MASTER_AGENT"
#set ENV_DIR "+incdir+../ENV"
#set TEST_DIR "+incdir+../TEST"
#set TEST_NAME ${1}
#set SEED ${2}

#vlog $(MAS_PKG) $(ENV_PKG) $(TEST_PKG) $(TOP_TB) $(AGENT_DIR) $(ENV_DIR) $(TEST_DIR)
#vsim -novopt $(TOP_MODULE_NAME) +UVM_TESTNAME=$(TEST_NAME) -sv_seed $(SEED) 
vlog ../ENV/AHB_MASTER_AGENT/ahb_mas_pkg.sv ../ENV/AHB_SLAVE_AGENT/ahb_slv_pkg.sv ../ENV/ahb_env_pkg.sv ../TEST/ahb_test_pkg.sv ../TOP/ahb_tb_top.sv +incdir+../ENV/AHB_MASTER_AGENT +incdir+../ENV/AHB_SLAVE_AGENT +incdir+../ENV +incdir+../TEST +define+LOOP_BACK
vsim -novopt ahb_tb_top +UVM_TESTNAME=${1} -sv_seed ${2} 
run 0ns
do wave.do
configure wave -signalnamewidth 1
run -all
