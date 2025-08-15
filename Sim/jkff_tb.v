`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:48:20
// Design Name: 
// Module Name: jkff_tb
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


module jkff_tb;
reg clk,j,k;
wire q,qbar;
jkff dut(clk,j,k,q,qbar);
initial begin
    clk=0;
    forever #5 clk=~clk;
end
initial begin
    $monitor("j=%b  k=%b  q=%b  qbar=%b",j,k,q,qbar);
    #10 j=0;k=0;
    #10 j=0;k=1;
    #10 j=1;k=0;
    #10 j=1;k=1;
    #10 $finish;
end
endmodule
