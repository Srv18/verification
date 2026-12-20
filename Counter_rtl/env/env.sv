 
class env;

txn_generator gen;
dut_monitor dut_mon;
dut_driver dut_drv;

mailbox #(counter_txn) gen2drv,mon2rm, mon2sb, rm2sb;
virtual bus_if.DRIVE_MP drv_mp;
virtual bus_if.MON_MP mon_if;
real clk_period;
  
  function new( virtual bus_if.DRIVE_MP drv_mp, virtual bus_if.MON_MP mon_if,real clk_period);
this.drv_mp = drv_mp;
this.mon_if = mon_if;
    this.clk_period = clk_period;
endfunction

virtual function void build();
gen2drv = new();
mon2rm = new();
mon2sb = new();
rm2sb = new();
gen = new(gen2drv);
dut_mon = new(mon2rm, mon2sb, mon_if);
  dut_drv = new(gen2drv, drv_mp,clk_period);
endfunction

virtual task run();
  dut_drv.reset_dut();

  fork
gen.start();
dut_drv.start();
dut_mon.start();
join_none
endtask


endclass
