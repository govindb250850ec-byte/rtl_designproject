`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 23:55:45
// Design Name: 
// Module Name: clkgen_proj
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


module clkgen_proj(clk,rst,tick);
parameter divisor=10;
input clk,rst;
output reg tick;
reg [31:0] cnt;
always@(posedge clk or posedge rst)
begin
if(rst)
begin
tick<=0;
cnt<=32'b0;
end
else if(cnt==divisor-1)
begin
tick<=1;
cnt<=32'b0;
end
else
begin
tick<=0;
cnt<=cnt+1;
end
end    

endmodule
