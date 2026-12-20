`timescale 1ns / 1ps

import env_pkg::*;
import test_pkg::*;

module tb();

bit clk;

bus_if drv_if(clk);
moudule_six_counter DUT (.clk_i(clk),.rstn_i(drv_if.rstn),.count_o(drv_if.count),.en_i(drv_if.en),.is_disabled(drv_if.is_disabled));

initial forever #5 clk = ~clk;
initial $timeformat (-9, 1, " ns", 13);
initial #200 $finish;
initial $monitor("Time :%t | Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",$time,drv_if.count,drv_if.en,drv_if.is_disabled,drv_if.rstn);

base_test test_h;

initial begin
test_h = new(drv_if);
test_h.build();
test_h.run();
end

endmodule
