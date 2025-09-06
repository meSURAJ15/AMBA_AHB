`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.08.2025 14:24:59
// Design Name: 
// Module Name: decoder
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


module decoder(
input [1:0] sel,
output reg hsel_1,
output reg hsel_2,
output reg hsel_3,
output reg hsel_4


    );
    
    always@(*) begin
    case (sel)
   2'b00 : {hsel_1,hsel_2, hsel_3, hsel_4} =  4'b1000;
   2'b01 : {hsel_1,hsel_2, hsel_3, hsel_4} =  4'b0100;
   2'b10 : {hsel_1,hsel_2, hsel_3, hsel_4} =  4'b0010;
   2'b11 : {hsel_1,hsel_2, hsel_3, hsel_4} =  4'b0001;
   default : {hsel_1,hsel_2, hsel_3, hsel_4} =  4'b0000;
    endcase
    end
endmodule
