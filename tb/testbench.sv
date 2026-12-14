// Code your testbench here
// or browse Examples
`include "ram_if.sv"

`include "env_pkg.sv"
`include "test_pkg.sv"
import env_pkg::*;
import test_pkg::*;



 

module tb;
   
  bit clk;
  ram_if bus_if(clk);
  test test_h;
  string test_type = "base";
  initial begin
    
    case(test_type)
      "base": begin
        test_h = new(bus_if);
      end
      "extended": begin
        //works here cause this is the first line in a 
        //procedural statement
        ext_test ext_h = new(bus_if);
        test_h = ext_h;
      end
    endcase
    
    
    test_h.build();
    test_h.run();
    
    
  end
  
  
  initial forever #5 clk = ~ clk;
    
  initial #50 $finish;
   
endmodule