`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 11:12:41
// Design Name: 
// Module Name: tb_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_top(

    );
    
    bit [2:0] count_o;
    bit en_i,is_disabled,rstn_i;
    
    
    bit clk_i;
//    drv_if.DRIVE_MP drv_mp; 

// writing this creating a drv_mp and then driving drv_mp.drive_cb.en <= 1 (is causing errpr)

    bus_if drv_if(clk_i);
   moudule_six_counter DUT (.clk_i(drv_if.clk),.rstn_i(drv_if.rstn),.count_o(drv_if.count),.en_i(drv_if.en),.is_disabled(drv_if.is_disabled));
//   moudule_six_counter DUT (.clk_i(clk_i),.rstn_i(rstn_i),.count_o(count_o),.en_i(en_i),.is_disabled(is_disabled));

    
    initial forever #5 clk_i = ~clk_i;
     initial
      $timeformat (-9, 3, " ns", 13);
    
    initial #200 $finish;
    
    //virtual to make it a variable poinint to the actual drv_if
    //if look closely this is what happens in class based too
    virtual bus_if.DRIVE_MP drv_mp = drv_if;
    
    initial begin
//        drv_mp = drv_if;

        #5 drv_mp.drive_cb.en <= 1;
        #10 drv_mp.rstn <= 1;
    
//           #5  en_i <= 1;
//        #10 rstn_i <= 1;
    
    end
    
    initial $monitor("Time :%t | Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",$time,drv_if.count,drv_if.en,drv_if.is_disabled,drv_if.rstn);
//        initial $monitor("Time :%t | Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",$time,drv_if.count,drv_if.en,drv_if.is_disabled,drv_if.rstn);

//        initial $monitor("Time :%t | Count : %0d | En : %0b | Disbled : %0b | Rst: %0b",$time, count_o,en_i,is_disabled,rstn_i);

    
    
endmodule
