class wr_mon;
  virtual ram_if.WR_MON_MP wr_mon_if;
  mailbox #(ram_txn) wr_mon2rm;
  ram_txn data2mon, data2rm;
  function new(virtual ram_if.WR_MON_MP wr_mon_if,  mailbox #(ram_txn) wr_mon2rm);
    this.wr_mon_if = wr_mon_if;
    this.wr_mon2rm = wr_mon2rm;
    data2mon = new();
  endfunction
  
  virtual task monitor;
    @(wr_mon_if.wr_mon_cb)
    data2mon.data_in = wr_mon_if.wr_mon_cb.data_in;
    data2mon.addr = wr_mon_if.wr_mon_cb.addr;
    data2mon.wr_en = wr_mon_if.wr_mon_cb.wr_en;
        
  endtask
  
  virtual task start;
    forever begin
      monitor();
      data2rm = new data2mon;
      data2rm.print("Inside Write Monitor");
      wr_mon2rm.put(data2rm);
    end
  endtask
  
endclass