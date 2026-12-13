`include "ram_pkg.sv"

import ram_pkg::*;

 

module tb;
  ram_txn tx,rcv,rdv2;
  generator gen;
  mailbox #(ram_txn) gen2wr,gen2rd;
  
  initial begin
    gen2wr = new();
    gen2rd = new();
    gen = new(gen2wr,gen2rd);
    gen.start();
    for(int i=0; i<no_of_transaction; i++) begin
      gen2wr.get(rcv);
      gen2rd.get(rdv2);
      rcv.loc("In gen2wr MailBox");
      rdv2.loc("In gen2rd MailBox");
    end
     
    
  end
   
endmodule