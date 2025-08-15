`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2025 21:44:55
// Design Name: 
// Module Name: decoder4x1_tb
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


module decoder4x1_tb;
reg [1:0]i;
wire [3:0]y;
decoder2x4 dut(y,i);
initial
begin
    $monitor("i=%b,  y=%b\n",i,y);
    #10 i=2'b00;
    #10 i=2'b01;
    #10 i=2'b10;
    #10 i=2'b11;
    #10 $finish;
end
endmodule
