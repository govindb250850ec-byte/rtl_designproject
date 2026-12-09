`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 11:25:49
// Design Name: 
// Module Name: counter_proj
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


module counter_proj(clk,rst,run,tick,sec,ten);
input clk,rst,run,tick;
output reg [3:0] sec,ten;
always@(posedge clk or posedge rst)
begin
if(rst)
begin
sec<=4'd0;
ten<=4'd0;
end
else if(run==1 && tick==1)
begin
if(sec==4'd9)
begin
sec<=4'd0;
if(ten==4'd5)
ten<=4'd0;
else
ten<=ten+1;
end
else
sec<=sec+1;
end
end
endmodule
