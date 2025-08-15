`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.08.2025 19:23:37
// Design Name: 
// Module Name: parallel4bit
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


module parallel4bit(s,cout,a,b,cin);
output [3:0]s;
output cout;
input [3:0]a,b;
input cin;
wire c1,c2,c3;
FA F1(s[0],c1,a[0],b[0],cin);
FA F2(s[1],c2,a[1],b[1],c1);
FA F3(s[2],c3,a[2],b[2],c2);
FA F4(s[3],cout,a[3],b[3],c3);
endmodule
