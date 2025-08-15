`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2025 19:57:52
// Design Name: 
// Module Name: highmux_tb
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


module highmux_tb;
reg [2:0]s;
reg [7:0]i;
wire y;
highmux dut(y,s,i);
initial
begin
    i=8'b10101010;
    $monitor("s=%d  i=%b  y=%b\n",s,i,y);
    #10 s=3'b000;
    #10 s=3'b001;
    #10 s=3'b010;
    #10 s=3'b011;
    #10 s=3'b100;
    #10 s=3'b101;
    #10 s=3'b110;
    #10 s=3'b111;
    #10 $finish;
end    

    
endmodule
