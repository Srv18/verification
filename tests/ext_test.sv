class ext_test extends test;
  ext_txn limit_txn;
  function new (virtual ram_if r_if);
    super.new(r_if);
  endfunction
  
  virtual function void build();
    super.build();
    limit_txn = new();
    env_h.gen.tx = limit_txn;

  endfunction
endclass