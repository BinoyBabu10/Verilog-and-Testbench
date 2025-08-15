`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 15:18:18
// Design Name: 
// Module Name: FS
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


module FS(s,bo,a,b,c);
input a,b,c;
output s,bo;
wire e1,o1,o2;
HS h1(e1,o1,a,b);
HS h2(s,o2,e1,c);
or u1(bo,o1,o2);
endmodule
