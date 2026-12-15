class test;
  
  env env_h;
  virtual ram_if r_if;
  
  function new(virtual ram_if r_if);
    this.r_if = r_if;
    env_h = new(r_if,r_if,r_if,r_if);
  endfunction
  
  virtual function void build();
    env_h.build();
  endfunction
  
  virtual function void run();
    env_h.run();
  endfunction
  
  
endclass