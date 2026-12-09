`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 12:16:37
// Design Name: 
// Module Name: seg7dec_proj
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


module seg7dec_proj(bcd,seg);
input [3:0] bcd;
output reg [6:0] seg;
always@(*)
begin
case(bcd)
4'd0:seg = 7'b1000000; // a,b,c,d,e,f ON; g OFF
4'd1:seg = 7'b1111001; // b,c ON
 4'd2:seg = 7'b0100100; // a,b,d,e,g ON
 4'd3:    seg = 7'b0110000; // a,b,c,d,g ON
            4'd4:    seg = 7'b0011001; // b,c,f,g ON
            4'd5:    seg = 7'b0010010; 
            4'd6:    seg = 7'b0000010; 
            4'd7:    seg = 7'b1111000; 
            4'd8:    seg = 7'b0000000; 
            4'd9:    seg = 7'b0010000; 
            default: seg = 7'b1111111;
            endcase
            end
            
endmodule
