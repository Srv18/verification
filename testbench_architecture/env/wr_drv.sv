class wr_drv;
  virtual ram_if.WR_DRV_MP wr_drv_if;
  
  ram_txn data2drv;
  mailbox #(ram_txn) gen2wr;
  
  function new (virtual ram_if.WR_DRV_MP wr_drv_if, mailbox #(ram_txn) gen2wr);
    this.wr_drv_if = wr_drv_if;
    this.gen2wr = gen2wr;
  endfunction
  
  virtual task drive;
    @(wr_drv_if.wr_drv_cb)
    wr_drv_if.wr_drv_cb.data_in <=data2drv.data_in;
    wr_drv_if.wr_drv_cb.addr <= data2drv.addr;
    wr_drv_if.wr_drv_cb.wr_en <= data2drv.wr_en;
    
    //drive function needs to be elaborated
  endtask
  
  virtual task start;
//     fork
       
        forever begin
          gen2wr.get(data2drv);
          data2drv.loc("Recv in write driver");
          drive();
        end
       
//      join_none
  endtask
endclass