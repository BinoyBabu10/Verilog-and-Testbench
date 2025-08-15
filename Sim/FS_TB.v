`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 15:23:22
// Design Name: 
// Module Name: FS_TB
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


module FS_TB;
reg a,b,c;
wire s,bo;
FS DUT(.s(s),.bo(bo),.a(a),.b(b),.c(c));
initial
begin
    $display("FS Testbench");
    $monitor("time=%t/t,a=%b/t,b=%b/t,c=%b/t,s=%b/t,borrow=%b",$time,a,b,c,s,bo);
    #20 a=0;b=0;c=0;
    #20 a=0;b=0;c=1;
    #20 a=0;b=1;c=0;
    #20 a=0;b=1;c=1;
    #20 a=1;b=0;c=0;
    #20 a=1;b=0;c=1;
    #20 a=1;b=1;c=0;
    #20 a=1;b=1;c=1;
    #20 $finish;
end    
    
    
endmodule
