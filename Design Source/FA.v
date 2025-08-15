`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 14:32:04
// Design Name: 
// Module Name: FA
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


module FA(s,carry,a,b,c);
output s,carry;
input a,b,c;
wire e1,o1,o2;
HA h1(e1,o1,a,b);
HA h2(s,o2,e1,c);
or u1(carry,o1,o2);
endmodule
