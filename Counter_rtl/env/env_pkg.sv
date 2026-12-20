 

package env_pkg;
parameter no_of_txn = 3;
parameter clk_period = 10;
`include "counter_txn.sv"
`include "txn_generator.sv"
`include "dut_driver.sv"
`include "dut_monitor.sv"
`include "env.sv"

endpackage
