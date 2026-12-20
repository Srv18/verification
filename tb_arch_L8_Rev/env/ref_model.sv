//to Review this one
class ref_model;
  mailbox #(ram_txn) wrmon2rm, rdmon2rm, rm2sb;
  ram_txn wrmon_data,rdmon_data;
  
  function new(mailbox #(ram_txn) wrmon2rm, rdmon2rm, rm2sb);
    this.wrmon2rm = wrmon2rm;
    this.rdmon2rm = rdmon2rm;
    this.rm2sb = rm2sb;
  endfunction
  
   virtual task start;
    forever begin
      rdmon2rm.get(rdmon_data);
      wrmon2rm.get(wrmon_data);
      rdmon_data.print("In Ref Model From Read Monitor");
      wrmon_data.print("In Ref Model From Write Monitor");
    end
  endtask
  
  
endclass