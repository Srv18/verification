package env_pkg;
	parameter int no_of_transaction = 3;
`include "ram_txn.sv"
`include "generator.sv"
`include "wr_drv.sv"
`include "rd_drv.sv"
`include "rd_mon.sv"
`include "wr_mon.sv"
`include "scrbd.sv"
`include "ref_model.sv"
`include "env.sv"

endpackage