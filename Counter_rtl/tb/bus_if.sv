interface bus_if(input bit clk);
bit [2:0] count;
bit en, is_disabled, rstn;

clocking drive_cb @(posedge clk);
default input #1 output #1;
output en;
endclocking

clocking mon_cb @(posedge clk);
default input #1 output #1;
input count,en ; 
endclocking

modport DRIVE_MP(clocking drive_cb, output rstn);
modport MON_MP(clocking mon_cb, input rstn,is_disabled);

endinterface