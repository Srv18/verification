class rd_mon;
  virtual ram_if.RD_MON_MP rd_mon_if;
  mailbox #(ram_txn) rdmon2sb,rdmon2rm;
  ram_txn data2mon,mon2sb,mon2rm;
  
  function new(virtual ram_if.RD_MON_MP rd_mon_if, mailbox #(ram_txn) rdmon2sb,rdmon2rm);
    this.rd_mon_if = rd_mon_if;
    this.rdmon2sb=rdmon2sb;
    this.rdmon2rm=rdmon2rm;
    data2mon = new();
  endfunction
  
  virtual task monitor;
    
    //sampling from clocking block alwayse use blocking assignment =
    
    @(rd_mon_if.rd_mon_cb)
    data2mon.data_out = rd_mon_if.rd_mon_cb.data_out;
    data2mon.addr=rd_mon_if.rd_mon_cb.addr;
    data2mon.rd_en = rd_mon_if.rd_mon_cb.rd_en;
    
  endtask
  
  virtual task start;
//     fork
      forever begin
        monitor();
        mon2sb = new data2mon;
        mon2rm = new data2mon;
        mon2sb.print("Inside Read Monitor");
        rdmon2sb.put(mon2sb);
        rdmon2rm.put(mon2rm);
      end
//     join_none
  endtask
  
endclass