 
class txn_generator;

counter_txn tx,data2drv;
mailbox #(counter_txn) gen2drv;

function new(mailbox #(counter_txn) gen2drv);
tx = new();
this.tx = tx;
this.gen2drv = gen2drv;
endfunction

virtual task start;
for(int i=0; i<no_of_txn; i++) begin
assert(tx.randomize());
data2drv = new tx;
data2drv.print("Generator");
gen2drv.put(data2drv);

end
endtask


endclass
