`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 15:10:54
// Design Name: 
// Module Name: HS_TB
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


module HS_TB;
reg a,b;
wire s,bo;
HS DUT(.s(s),.bo(bo),.a(a),.b(b));
initial
begin
    a=0;b=0;
    $display("HS TestBench");
    $monitor("time=%t\t,a=%b,\tb=%b\t,s=%b\t,borrow=%b\n",$time,a,b,s,bo);
end
initial
begin
    
    #20 a=0;b=1;
    #20 a=1;b=0;
    #20 a=1;b=1;
    $finish;
end    
endmodule
