`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2025 21:59:34
// Design Name: 
// Module Name: comparator_tb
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


module comparator_tb;
reg [1:0]a,b;
wire eq,gt,ls;
comparator dut(eq,gt,ls,a,b);
initial
begin
$monitor(" a=%b  b=%b  gt=%b  eq=%b  ls=%b\n",a,b,gt,eq,ls);
#10 a=2'b00; b=2'b11;
#10 a=2'b01; b=2'b10;
#10 a=2'b10; b=2'b01;
#10 a=2'b11; b=2'b00;
#10 a=2'b11;b=2'b11;
end
endmodule
