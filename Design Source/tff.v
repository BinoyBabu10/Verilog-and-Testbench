`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 20:01:02
// Design Name: 
// Module Name: tff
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


module tff(clk,t,q,qbar);
input clk,t;
output reg q;
output qbar;
always@(posedge clk)
begin
    if(t)
        q<=~q;
    else
        q<=q;
end 
assign qbar=~q;       
            
endmodule
