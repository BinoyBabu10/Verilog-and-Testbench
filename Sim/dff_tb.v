`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:54:07
// Design Name: 
// Module Name: dff_tb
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


module dff_tb;
reg clk,d;
wire q,qbar;
dff dut(clk,d,q,qbar);
initial
begin
    clk=0;
    forever #5 clk=~clk;
end
initial
begin
    $monitor("d=%b  q=%b  qbar=%b",d,q,qbar);
    #10 d=0;
    #10 d=1;
    #150 $finish;
end 
    
endmodule
