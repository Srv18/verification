`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 11:07:43
// Design Name: 
// Module Name: moudule_six_counter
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


module moudule_six_counter(
    input clk_i,
    input rstn_i,
    input en_i,
    output reg [2:0] count_o,
    output is_disabled
    );
    
    
    always @(posedge clk_i, negedge rstn_i) begin
        if(!rstn_i)
            count_o <= 0;
        else begin
        if(en_i) begin
            if(count_o == 5)
                 count_o <= 0;
            else
                count_o <= count_o + 1;
        end
        else
            count_o <= 0;
        end
    end
    
    assign is_disabled = (en_i)?1'b0:1'b1; 
    
endmodule
