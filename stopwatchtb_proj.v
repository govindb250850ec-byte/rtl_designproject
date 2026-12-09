`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 14:56:10
// Design Name: 
// Module Name: stopwatchtb_proj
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


module stopwatchtb_proj;
reg clk,rst,run;
wire [6:0] segu,segt;
stopwatch_proj uut(.clk(clk),.rst(rst),.run(run),.segu(segu),.segt(segt));
always#5 clk=~clk;
initial begin
clk=0;run=0;rst=1;#50;
@(negedge clk)
rst=0;run=1;#1500;
run=0;#100;
run=1;#400;
$finish;
end

endmodule
