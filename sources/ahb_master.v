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

    output reg [1:0] sel,
    output reg [31:0] haddr,
    output reg hwrite,
    output reg [2:0] hsize,
    output reg [2:0] hburst,
    output reg [3:0] hprot,
    output reg [1:0] htrans,
    output reg hready,
    output reg [31:0] hwdata,
    output reg [31:0] data_out
);

    // parameters for states
    localparam IDLE = 2'b00;
    localparam S1   = 2'b01;
    localparam S2   = 2'b10;
    localparam S3   = 2'b11;

    reg [1:0] state, next;

    // -------------------
    // State register
    // -------------------
    always @(posedge hclk or negedge hresetn) begin
        if (!hresetn)
            state <= IDLE;
        else
            state <= next;
    end

    // -------------------
    // Next state logic
    // -------------------
    always @(*) begin
        next = state; // default stay
        case (state)
            IDLE: begin
                if (enable) next = S1;
            end

            S1: begin
                if (wr) next = S2;
                else    next = S3;
            end

            S2: begin
                if (enable) next = S1;
                else        next = IDLE;
            end

            S3: begin
                if (enable) next = S1;
                else        next = IDLE;
            end
        endcase
    end

    // -------------------
    // Output logic
    // -------------------
    always @(*) begin
        // default assignments (avoid latches)
        sel     = 2'b00;
        haddr   = 32'h0;
        hwrite  = 1'b0;
        hsize   = 3'b000;
        hburst  = 3'b000;
        hprot   = 4'b0000;
        htrans  = 2'b00;
        hready  = 1'b0;
        hwdata  = 32'h0;
        data_out = 32'h0;

        case (state)
            IDLE: begin
                // all defaults already cover IDLE
            end

            S1: begin
                sel    = slave_sel;
                haddr  = addr;
                hwrite = wr;
                hsize  = 3'b010;         // example: word access
                hburst = 3'b000;
                hprot  = 4'b0011;
                htrans = 2'b10;          // NONSEQ
                hready = 1'b1;
                hwdata = data_in_a + data_in_b;
            end

            S2: begin // write state
                sel    = slave_sel;
                haddr  = addr;
                hwrite = 1'b1;
                hsize  = 3'b010;
                hburst = 3'b000;
                hprot  = 4'b0011;
                htrans = 2'b10;
                hready = 1'b1;
                hwdata = data_in_a + data_in_b;
            end

            S3: begin // read state
                sel     = slave_sel;
                haddr   = addr;
                hwrite  = 1'b0;
                hsize   = 3'b010;
                hburst  = 3'b000;
                hprot   = 4'b0011;
                htrans  = 2'b10;
                hready  = 1'b1;
                data_out = hrdata;      // <-- capture slave data
            end
        endcase
    end

endmodule
