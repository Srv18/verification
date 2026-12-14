class ram_txn;
  rand bit [11:0] addr;
  rand bit rd_en, wr_en;
  rand bit [15:0] data_in;
  bit [15:0] data_out;
  
  constraint no_conflict { {rd_en,wr_en} != 2'b00;}
  constraint low_add {addr <= 256;}
  constraint small_packets{data_in <= 128;}
  
  
  
  virtual function void print(string msg ="BLANK");
    $display("=============================");
    $display("Packets as in : %0s at %0t",msg, $time );
    $display("Packet address %0h",this);
    $display("Addr %0d",addr);
    $display("Rd_en %0d",rd_en);
    $display("Wr_en %0d",wr_en);
    $display("Data_in %0d",data_in);
    $display("Data_out %0d",data_out);
 
  endfunction
  
  virtual function void loc(string msg ="BLANK");
    $display("=============================");
     $display("Packets as in : %0s at %0t",msg, $time );
    $display("Packet address %0h",this);
 
  endfunction
  
endclass