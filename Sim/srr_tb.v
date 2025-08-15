`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:34:37
// Design Name: 
// Module Name: srr_tb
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


module srr_tb;
reg clk,s,r;
wire q,qbar;
srff dut(clk,s,r,q,qbar);
initial begin
    clk=0;
    forever #5 clk=~clk;
end
initial begin
    $monitor("s=%b  r=%b  q=%b  qbar=%b",s,r,q,qbar);
    #10 s=0;r=0;
    #10 s=0;r=1;
    #10 s=1;r=0;
    #10 s=1;r=1;
    #10 $finish;
end    

endmodule
