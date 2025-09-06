`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.08.2025 14:32:55
// Design Name: 
// Module Name: multiplexer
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


module multiplexer(
input [1:0] sel,
input [31:0] hrdata_1,
input [31:0] hrdata_2,
input [31:0] hrdata_3,
input [31:0] hrdata_4,


input hreadyout1,
input hreadyout2,
input hreadyout3,
input hreadyout4,

input hresp1,
input hresp2,
input hresp3,
input hresp4,

output reg [31:0] hrdata,
output reg hreadyout,
output reg hresp

);


always@(*) begin
    case(sel) 
    2'b00 : {hrdata,hreadyout , hresp} = {hrdata_1, hreadyout1, hresp1};
    2'b01 : {hrdata,hreadyout , hresp} = {hrdata_2, hreadyout2, hresp2};
    2'b10 : {hrdata,hreadyout , hresp} = {hrdata_3, hreadyout3, hresp3};
    2'b11 : {hrdata,hreadyout , hresp} = {hrdata_4, hreadyout4, hresp4};
    endcase
end

endmodule
