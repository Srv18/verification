interface ram_if(input bit clk);
  bit [11:0] addr;
  bit rd_en, wr_en;
  bit [15:0] data_in;
  bit [15:0] data_out;
  
  clocking wr_drv_cb @(posedge clk);
    default input #1 output #1;
    output addr, wr_en,data_in;
  endclocking
  
  clocking rd_drv_cb @(posedge clk);
    default input #1 output #1;
    output addr, rd_en;
   endclocking
  
  clocking wr_mon_cb @(posedge clk);
    default input #1 output #1;
    input addr, wr_en,data_in;
  endclocking
  
  
  clocking rd_mon_cb @(posedge clk);
    default input #1 output #1;
    input addr, rd_en,data_out;
  endclocking
  
  modport WR_DRV_MP(clocking wr_drv_cb);
  modport RD_DRV_MP(clocking rd_drv_cb);
    modport WR_MON_MP(clocking wr_mon_cb);
      modport RD_MON_MP(clocking rd_mon_cb);
        

  
endinterface