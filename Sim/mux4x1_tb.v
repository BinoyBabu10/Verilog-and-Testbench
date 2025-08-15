`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2025 19:48:32
// Design Name: 
// Module Name: mux4x1_tb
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


module mux4x1_tb;
reg [3:0]i;
reg [1:0]s;
wire y;
mux4x1 dut(y,s,i);
initial
begin
    i=4'b1001;
    $monitor("i=%b,  s=%d  y=%b\n",i,s,y);
    #10 s=2'b00;
    #10 s=2'b01;
    #10 s=2'b10;
    #10 s=2'b11;
    #10 $finish;
end    
    
endmodule
