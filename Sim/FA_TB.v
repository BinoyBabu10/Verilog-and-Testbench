`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 14:41:35
// Design Name: 
// Module Name: FA_TB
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


module FA_TB;
wire s,carry;
reg a,b,c;
FA DUT(.s(s),.carry(carry),.a(a),.b(b),.c(c));
initial
begin
a=0;b=0;c=0;
$display("FA TESTBENCH");
end
initial
begin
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
