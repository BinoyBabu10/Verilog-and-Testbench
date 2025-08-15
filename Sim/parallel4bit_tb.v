`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.08.2025 19:30:05
// Design Name: 
// Module Name: parallel4bit_tb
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


module parallel4bit_tb;
reg [3:0]a,b;
reg cin;
wire [3:0]s;
wire cout;
parallel4bit DUT(s,cout,a,b,cin);
initial
begin
#10 $monitor(" s=%d  cout=%d",s,cout);
    
    #10 a=10;b=2;cin=0;
    #10 $finish;
end

endmodule
