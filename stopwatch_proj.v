`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 14:40:56
// Design Name: 
// Module Name: stopwatch_proj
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


module stopwatch_proj(clk,rst,run,segu,segt);
input clk,rst,run;
output [6:0]segu,segt;
wire tick;
wire [3:0] sec,ten;
clkgen_proj #(.divisor(10)) c1(.clk(clk),.rst(rst),.tick(tick));
counter_proj c2(.clk(clk),.rst(rst),.run(run),.tick(tick),.sec(sec),.ten(ten));
seg7dec_proj ones(.bcd(sec),.seg(segu));
seg7dec_proj tens(.bcd(ten),.seg(segt));
endmodule
