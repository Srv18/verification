class env;
  
  generator gen;
  wr_drv write;
  rd_drv read;
  rd_mon read_mon;
  wr_mon write_mon;
  scrbd scoreboard;
  ref_model reference;
  mailbox #(ram_txn) gen2wr,gen2rd,rdmon2sb,rdmon2rm,wrmon2rm,rm2sb;
  
  virtual ram_if.RD_DRV_MP rd_if;
  virtual ram_if.RD_MON_MP rd_mon_if;
  virtual ram_if.WR_DRV_MP wr_drv_if;
  virtual ram_if.WR_MON_MP wr_mon_if;
  
  function new( virtual ram_if.RD_DRV_MP rd_if, virtual ram_if.RD_MON_MP rd_mon_if, virtual 							ram_if.WR_DRV_MP wr_drv_if, virtual ram_if.WR_MON_MP wr_mon_if);
    this.rd_if = rd_if;
    this.rd_mon_if = rd_mon_if;
    this.wr_drv_if = wr_drv_if;
    this.wr_mon_if = wr_mon_if;
    
  endfunction	
  
  virtual function void build();
    gen2wr = new();
    gen2rd = new();
    rdmon2sb = new();
    rdmon2rm = new();
    wrmon2rm = new();
    rm2sb = new();
    gen = new(gen2wr,gen2rd);
    write = new( wr_drv_if,gen2wr);
    read = new(rd_if, gen2rd);
    read_mon = new(rd_mon_if,rdmon2sb,rdmon2rm);
    write_mon = new(wr_mon_if, wrmon2rm);
    
    //to see for these two
    scoreboard = new(rdmon2sb,rm2sb);
    reference = new(wrmon2rm, rdmon2rm, rm2sb);
  endfunction

  virtual function void run();
    
    //use fork join_non here itself not at individual func level
    fork
      gen.start();
      write.start();
      read.start();
      read_mon.start();
      write_mon.start();
      
      //
      scoreboard.start();
      reference.start();
    join_none
  endfunction
  
endclass