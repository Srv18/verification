class generator;
  ram_txn tx,data2send;
  mailbox #(ram_txn) gen2rd,gen2wr;
  
  function new(mailbox #(ram_txn) gen2rd,gen2wr);
    tx = new();
    this.gen2rd = gen2rd;
    this.gen2wr = gen2wr;
   
  endfunction
  
  task start;
    fork
      begin
        for(int i=0; i<no_of_transaction; i++) begin
          assert(tx.randomize());
          data2send = new tx;
          data2send.loc("generator");
          gen2rd.put(data2send);
          gen2wr.put(data2send);
        end
      end
    join_none
  endtask
  
endclass