class scrbd;
  mailbox #(ram_txn) rdmon2sb,rm2sb;
  ram_txn rdmon_data, sb2rm_data;
  function new( mailbox #(ram_txn) rdmon2sb,rm2sb);
    this.rdmon2sb = rdmon2sb;
    this.rm2sb = rm2sb;
  endfunction
  
  virtual task start;
    forever begin
      rdmon2sb.get(rdmon_data);
      rdmon_data.print("In Scoreboard From Read Monitor");
    end
  endtask
  
endclass