`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2025 19:22:07
// Design Name: 
// Module Name: barrel_shifter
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


module barrel_shifter(data_out,data_in,shift_amt,shift_dir);
output reg [7:0]data_out;
input shift_dir; //left=0,,right=1;
input [2:0]shift_amt;
input [7:0]data_in;
always@(*)
begin
    if(shift_dir==0)
        data_out=data_in<<shift_amt;
    else
        data_out=data_in>>shift_amt;
end
        
            
endmodule
