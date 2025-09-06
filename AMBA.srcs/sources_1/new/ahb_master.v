`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: mybyte
// Engineer: SURAJ
// 
// Create Date: 27.08.2025 17:28:41
// Design Name: 
// Module Name: ahb_master
// Project Name: AMBA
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


module ahb_master(
input hclk,
input hresetn,
input enable,
input [31:0] data_in_a,
input [31:0] data_in_b,
input [31:0] addr,
input wr,
input hreadyout,
input hresp,
input [31:0] hrdata,
input [1:0] slave_sel,

output hmastclock,
output reg [1:0] sel,
output reg [31:0] haddr,
output reg hwrite,
output reg [2:0] hsize,
output reg [2:0] hburst,
output reg [3:0] hprot,
output reg [1:0] htrans,
output reg hready,
output reg [31:0] hwdata,
output reg [32:0] data_out );


//parameters used in state declr
reg [1:0] state , next;
parameter IDLE = 2'b00 ;
parameter S1 = 2'b01 ;
parameter S2 = 2'b10 ;
parameter S3 = 2'b11 ;

//present state logic

always @(posedge(hclk)) begin
    if (hresetn == 1'b0)state <= IDLE;
    else state <= next;
end

//next state logic

always@(*) begin
    case(state)
    IDLE : begin
                sel <= 2'b00;
                haddr <= 32'h0000_0000;
                hwrite <= 1'b0;
                hsize <= 2'b00;
                hburst <= 3'b000;
                hprot <= 4'b0000;
                htrans <= 2'b00;
                hready <= 1'b0;
                hwdata <= 32'h0000_0000;
                dout <= 1'b0;
                
            if (enable  == 1'b1 ) next <= S1 ;
            else next = IDLE;
                
    end
    S1 :begin
                sel <= slave_sel;
                haddr <= addr;
                hwrite <= wr;
                hburst <= 3'b000;
                hready <= 1'b1;
                hwdata <= data_in_a + data_in_b;
                dout <= dout;
                
            if (wr == 1'b1 ) next = S2 ;
            else next = S3;  
     end
     S2 :begin
                 sel <= slave_sel;
                 haddr <= addr;
                 hwrite <= wr;
                 hburst <= 3'b000;
                 hready <= 1'b1;
                 hwdata <= data_in_a + data_in_b;
                 dout <= dout;
                 
             if (enable  == 1'b1 ) next = S1 ;
             else next = IDLE;  
          end 
          
    S3 :begin
                sel <= slave_sel;
                haddr <= addr;
                hwrite <= wr;
                hburst <= 3'b000;
                hready <= 1'b1;
                hwdata <= hwdata;
                dout <= dout;
                
            if (enable  == 1'b1 ) next = S1 ;
            else next = IDLE;  
         end 
     
      
    default : begin
                 sel <= slave_sel;
                 haddr <= addr;
                 hwrite <= hwrite;
                 hburst <= hburst;
                 hready <= 1'b0;
                 hwdata <= hwdata;
                 dout <= dout;
                 
             next = IDLE;  
          end
    
    endcase


end


endmodule
