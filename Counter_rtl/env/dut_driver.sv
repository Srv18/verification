 
class dut_driver;

virtual bus_if.DRIVE_MP drv_mp;
mailbox #(counter_txn) gen2drv;
counter_txn data2drv;
real clk_period;
  
  function new(mailbox #(counter_txn) gen2drv,virtual bus_if.DRIVE_MP drv_mp,real clk_period);
this.drv_mp = drv_mp;
this.gen2drv = gen2drv;
    this.clk_period = clk_period;
endfunction


// I beliwve it is needed to run them in parallel as if we write @() any where it will make the rstn signal drive
// kind of synchronous as it will wait for clock cycle to complete
virtual task drive;
fork
begin
  repeat(data2drv.rst_offset)@(drv_mp.drive_cb);
drv_mp.rstn <= data2drv.rst_n;
  #(data2drv.rst_pls *(clk_period / 100.0));
  drv_mp.rstn <= 1;
end
begin
  @(drv_mp.drive_cb);
drv_mp.drive_cb.en <= data2drv.en;
   repeat (data2drv.en_hold)@(drv_mp.drive_cb);
end
join
endtask

virtual task start;
forever begin
gen2drv.get(data2drv);
data2drv.print("Driver");
drive();
end
endtask
  
  virtual task reset_dut;
    drv_mp.drive_cb.en <= 0;
    drv_mp.rstn <= 1;
    #(clk_period);
     drv_mp.rstn <= 0;
    #(clk_period);
    drv_mp.rstn <= 1;
    #(clk_period/2.0);
  endtask

endclass
