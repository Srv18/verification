class dut_monitor;

mailbox #(counter_txn) mon2rm, mon2sb;
counter_txn data2rm, data2sb,data2mon;
virtual bus_if.MON_MP mon_if;

function new(mailbox #(counter_txn) mon2rm, mon2sb,virtual bus_if.MON_MP mon_if);
this.mon2rm = mon2rm;
this.mon2sb = mon2sb;
this.mon_if = mon_if;
data2mon = new();
endfunction


virtual task monitor;
fork
begin
  @(negedge mon_if.rstn); 
data2mon.rst_n = mon_if.rstn;
data2mon.count = mon_if.mon_cb.count;
data2mon.is_disabled = mon_if.is_disabled;

end
begin
@(mon_if.mon_cb);
data2mon.count = mon_if.mon_cb.count;
data2mon.en = mon_if.mon_cb.en;
data2mon.is_disabled = mon_if.is_disabled;

end
join_any
  disable fork;
endtask

virtual task start;
forever begin
monitor();
data2mon.print("Monitor");
data2rm = new data2mon;
data2sb = new data2mon;
mon2rm.put(data2rm);
mon2sb.put(data2sb);
end
endtask


endclass
