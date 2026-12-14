class ext_txn extends ram_txn;
  
  constraint limited_data_in{data_in inside {[3:10]};}
  constraint fixed_addr{addr == 5; };
  
endclass