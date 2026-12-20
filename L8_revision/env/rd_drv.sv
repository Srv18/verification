class rd_drv;
  ram_txn data2drv;
  mailbox #(ram_txn) gen2rd;
  virtual ram_if.RD_DRV_MP rd_if;
  
  function new(virtual ram_if.RD_DRV_MP rd_if, mailbox #(ram_txn) gen2rd);
    this.rd_if = rd_if;
    this.gen2rd = gen2rd;
  endfunction
  
  virtual task drive;
    @(rd_if.rd_drv_cb)
    rd_if.rd_drv_cb.addr <=data2drv.addr;
    rd_if.rd_drv_cb.rd_en <= data2drv.rd_en;
    
  endtask
  
  
  virtual task start;
//     fork
      forever begin
        gen2rd.get(data2drv);
        data2drv.loc("From Read Driver");
        drive();
      end
//     join_none
  endtask
  
endclass