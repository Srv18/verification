class counter_txn;
bit[2:0] count;
rand bit en,rst_n;
bit is_disabled;

  rand int rst_offset,rst_pls ,en_hold;
  //w.r.t clock cycles
  
  constraint rst_prob{rst_n dist {0:=20, 1:=80};}
  constraint en_prob {en dist {0:=40, 1:= 60};}
  constraint reset_pulse {
    if(rst_n == 0) {
      rst_offset inside {[0:en_hold]};
      rst_pls inside {[50:200]};
    }
      else {
        rst_offset == 0;
        rst_pls == 0;
      }
  }
        constraint enable_hold {
           
          en_hold inside {[1:50]};
        }
    constraint rst_order {
    solve rst_n before rst_offset, rst_pls;
  }

  

virtual function void print(string msg ="BLANK");
$display("=================================");
$display("I am from %0s and available at %0h at time %0t",msg,this,$time);
$display("Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",count,en,is_disabled,rst_n);
endfunction

virtual function void loc(string msg = "BLANK");
$display("=================================");
$display("I am from %0s and available at %0h at time %0t",msg,this,$time);
endfunction
    
    function void post_randomize();
		$display("=================================");
      $display("Yo the current flags are");
      $display("en: %0d | rst_n :%0d | rst_offset :%0d| rst_pls :%0d | en_hold : %0d",en,rst_n,rst_offset,rst_pls, en_hold);
    endfunction

endclass