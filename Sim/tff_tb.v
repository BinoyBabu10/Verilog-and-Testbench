`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 20:04:48
// Design Name: 
// Module Name: tff_tb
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


module tff_tb;
reg clk,t;
wire q,qbar;
dff dut(clk,t,q,qbar);
initial
begin
    clk=0;
    forever #5 clk=~clk;
end
initial begin
    $monitor("t=%b  q=%b  qbar=%b",t,q,qbar);
    #10 t=0;
    #10 t=1;
    #10 t=0;
    #10 t=1;
    #10 t=0;
    #10 t=1;
    #10 t=0;
    #10 t=1;
    #10 t=0;
    #10 t=1;
    #10 t=0;
    #10 t=1;
    #30 $finish;
 end   
        
endmodule
