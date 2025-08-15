`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:29:07
// Design Name: 
// Module Name: srff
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


module srff(clk,s,r,q,qbar);
input clk;
input s,r;
output reg q,qbar;
always@(posedge clk)
begin
    case({s,r})
        2'b00:;
        2'b01:begin
            q<=0;
            qbar<=1;
        end
        2'b10:begin
            q<=1;
            qbar<=0;
        end
        2'b11:begin
            q<=1'bx;
            qbar<=1'bx;
        end
    endcase
end    
                
            
endmodule
