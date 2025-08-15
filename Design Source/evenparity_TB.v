`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2025 19:32:42
// Design Name: 
// Module Name: evenparity_TB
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


module evenparity_TB;
reg a,b,c;
wire y;
evenparity DUT(y,a,b,c);
initial
begin
    $display("Even Parity TB");
    $monitor("time=%t\t,a=%b\t,b=%b\t,c=%b\t,y=%b\n",$time,a,b,c,y);
    #10 a=0;b=0;c=0;
    #10 a=0;b=0;c=1;
    #10 a=0;b=1;c=0;
    #10 a=0;b=1;c=1;
    #10 a=1;b=0;c=0;
    #10 a=1;b=0;c=1;
    #10 a=1;b=1;c=0;
    #10 a=1;b=1;c=1;
    #10 $finish;
end    
    
endmodule
