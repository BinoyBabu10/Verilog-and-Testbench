`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 14:17:59
// Design Name: 
// Module Name: HA_TB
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


module HA_TB;
reg A,B;
wire S,C;
HA dut(.s(S),.c(C),.a(A),.b(B));
initial
begin
    $display("HA TestBench");
    $monitor("time=%t\t a=%b\t b=%b\t s=%b\t c=%b\n",$time,A,B,S,C);
    #10 A=0;B=0;
    #10 A=0;B=1;
    #10 A=1;B=0;
    #10 A=1;B=1;
    #20 $finish;
end    
    



endmodule
