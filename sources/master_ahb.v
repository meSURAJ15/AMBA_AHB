`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.09.2025 00:15:55
// Design Name: 
// Module Name: master_ahb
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

module master_ahb (
    input  wire        hclk,
    input  wire        hresetn,
    input  wire        enable,
    input  wire [31:0] data_in_a,
    input  wire [31:0] data_in_b,
    input  wire [31:0] addr,
    input  wire        wr,            // write/read select
    input  wire        hreadyout,     // from slave
    input  wire        hresp,         // from slave
    input  wire [31:0] hrdata,        // from slave
    input  wire [1:0]  slave_sel,     // select slave

    // outputs to AHB
    output reg  [1:0]  sel,
    output reg  [31:0] haddr,
    output reg         hwrite,
    output reg  [3:0]  hprot,
    output reg  [2:0]  hsize,
    output reg  [2:0]  hburst,
    output reg  [1:0]  htrans,
    output reg         hmastlock,
    output reg         hready,
    output reg  [31:0] hwdata,

    // final data to top
    output reg  [31:0] data_out
);

    // internal register
    reg [31:0] dout;

    // Example FSM states (simplified)
    localparam IDLE   = 2'b00,
               WRITE  = 2'b01,
               READ   = 2'b10;

    reg [1:0] state, next_state;

    // FSM: state transition
    always @(posedge hclk or negedge hresetn) begin
        if (!hresetn)
            state <= IDLE;
        else
            state <= next_state;
    end

    // FSM: next-state logic
    always @(*) begin
        next_state = state;
        case (state)
            IDLE: begin
                if (enable && wr)
                    next_state = WRITE;
                else if (enable && !wr)
                    next_state = READ;
            end
            WRITE: begin
                if (hreadyout)
                    next_state = IDLE;
            end
            READ: begin
                if (hreadyout)
                    next_state = IDLE;
            end
        endcase
    end

    // FSM: output logic
    always @(posedge hclk or negedge hresetn) begin
        if (!hresetn) begin
            sel      <= 2'b00;
            haddr    <= 32'b0;
            hwrite   <= 1'b0;
            hprot    <= 4'b0011;
            hsize    <= 3'b010;   // word = 32-bit
            hburst   <= 3'b000;   // single transfer
            htrans   <= 2'b00;
            hmastlock<= 1'b0;
            hready   <= 1'b1;
            hwdata   <= 32'b0;
            dout     <= 32'b0;
            data_out <= 32'b0;
        end else begin
            case (state)
                IDLE: begin
                    sel   <= slave_sel;
                    haddr <= addr;
                    hwrite<= wr;
                    htrans<= 2'b10;   // NONSEQ
                end

                WRITE: begin
                    hwdata <= data_in_a + data_in_b; // example operation
                end

                READ: begin
                    if (hreadyout && !hresp)
                        dout <= hrdata;   // capture read data
                end
            endcase
            data_out <= dout;
        end
    end

endmodule

