`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.08.2025 14:19:40
// Design Name: 
// Module Name: ahb_top_tb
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


module ahb_top_tb();

    reg hclk;
    reg hresetn;
    reg enable;
    reg [31:0] data_in_a;
    reg [31:0] data_in_b;
    reg [1:0] slave_sel;
    //reg write;
    
    reg [31:0] addr;
    reg wr;

    
    wire [31:0] data_out;
    
    initial 
        begin
        hclk = 1'b0;
        hresetn = 1'b1;
        enable = 1'b0;
        data_in_a = 32'd0;
        data_in_b = 32'd0;
        slave_sel = 2'b0;
        
        
        
        #10 hresetn = 0;
        #10 hresetn = 1;
        end
        
        always #5 hclk = ~hclk;
        
        task reset_dut();
            begin
                @(negedge hclk)
                   hresetn = 0;
                @(negedge hclk) 
                   hresetn = 1;
                   end
       endtask
       
       task write_dut(input [1:0] sel, input[31:0] address_input , input [31:0] a , input [31:0] b );
                begin
                
                        @(negedge hclk)
                        slave_sel = sel;
                        enable = 1'b1;
                        addr = address_input;
                        
                        @(negedge hclk)
                             data_in_a = a;
                             data_in_b = b;
                             wr = 1'b1;
                             
                             
                        @(negedge hclk) 
                        enable  = 1'b0;
                end
                             
                        
        endtask
        
        
        task read_dut(input [1:0] sel, input [31:0] address);
                begin
                
                        @(negedge hclk)
                        enable = 1'b1;
                        slave_sel = sel;
                        addr = address;
                        
                        @(negedge hclk)
                        wr = 1'b0;
                        
                        @(negedge hclk) 
                        wr = 1'b0;
                        
                        @(negedge hclk) 
                        wr = 1'b0;
                        
                         @(negedge hclk) 
                         enable = 1'b0;
                             
                end
        endtask
        
        
        initial
        begin
        //slave 1
        write_dut (2'b00,32'd1, 32'd5, 32'd10);
        read_dut (2'b00,32'd1);
        //slave2
        write_dut (2'b01,32'd2, 32'd11, 32'd13);
        read_dut (2'b01,32'd2);
        //slave3
        write_dut (2'b10,32'd3,32'd17,32'd13);
        read_dut (2'b10, 32'd3);
        //slave4
        write_dut(2'b11,32'd4,32'd11,32'd13);
        read_dut (2'b11,32'd4);
        end
        
        ahb_top dut (.hclk(hclk),.hresetn(hresetn),.enable (enable),.data_in_a(data_in_a),
        .data_in_b(data_in_b),.add(addr),.write(write),.slave_sel(slave_sel),
        .data_out(data_out));
        
      /*  ahb_top dut (
            .hclk(hclk),
            .hresetn(hresetn),
            .enable(enable),
            .data_in_a(data_in_a),
            .data_in_b(data_in_b),
            .addr(addr),
            .wr(wr),
            .slave_sel(slave_sel),
            .data_out(data_out)
        );
        */

        
        
        
       
                   
    
    
    
endmodule
