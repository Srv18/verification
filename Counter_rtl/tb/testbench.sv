`timescale 1ns / 1ps
// `include "env_pkg.sv"
//already present in test_pkg
//everything shall be in test_pkg only and it shall be used
`include "test_pkg.sv"
`include "bus_if.sv"
// import env_pkg::*;
import test_pkg::*;

/*
In run option paste this
+ntb_random_seed_automatic

To replay a specific run later: pass a fixed number instead, like +ntb_random_seed=42
(You can check what seed VCS picked by printing $get_initial_random_seed() in your testbench.)

to get random_seed


f you happened to use legacy Verilog $random, it ignores that flag and stays fixed unless you explicitly pass it a changing seed variable.
*/

module tb();

   localparam real CLK_PERIOD = 10.0;

  
bit clk;
  always #(CLK_PERIOD / 2.0) clk = ~clk;
bus_if drv_if(clk);
moudule_six_counter DUT (.clk_i(clk),.rstn_i(drv_if.rstn),.count_o(drv_if.count),.en_i(drv_if.en),.is_disabled(drv_if.is_disabled));

 initial $timeformat (-9, 1, " ns", 13);
initial #2000 $finish;
initial $monitor("Time :%t | Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",$time,drv_if.count,drv_if.en,drv_if.is_disabled,drv_if.rstn);

base_test test_h;

initial begin
  $display("Initial Seed: %0d", $get_initial_random_seed());
  test_h = new(drv_if,CLK_PERIOD);
test_h.build();
test_h.run();
end
  
  initial begin
    $dumpfile("dumb.vcd");
    $dumpvars(0,tb);
  end

endmodule
