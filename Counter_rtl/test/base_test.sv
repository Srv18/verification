class base_test;

virtual bus_if counter_if;

env env_h;
real clk_period;
  function new(virtual bus_if counter_if,real clk_period );
this.counter_if=counter_if;
    this.clk_period = clk_period;
    env_h = new(counter_if,counter_if,clk_period);
endfunction

virtual function void build();
env_h.build();
endfunction

virtual task run();
env_h.run();
endtask

endclass