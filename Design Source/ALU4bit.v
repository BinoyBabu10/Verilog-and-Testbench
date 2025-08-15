`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:12:24
// Design Name: 
// Module Name: ALU4bit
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


module ALU4bit(result,carryout,a,b,alu_set);
output reg [3:0]result;
output reg carryout;
input [3:0]a,b;
input [2:0]alu_set;
always@(*)
begin
    case(alu_set)
    3'b000:{carryout,result}=a+b;
    3'b001:{carryout,result}=a-b;
    3'b010:result=a&b;
    3'b011:result=a|b;
    3'b100:result=a^b;
    3'b101:result=~a;
    3'b110:result=a<<1;
    3'b111:result=a>>1;
    default:result=4'b0000;
    endcase
 end
    
    
    
    
endmodule
