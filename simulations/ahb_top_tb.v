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


module ahb_top_tb;

    // Testbench signals
    reg hclk;
    reg hresetn;
    reg enable;
    reg [31:0] data_in_a;
    reg [31:0] data_in_b;
    reg [31:0] addr;
    reg wr;
    reg [1:0] slave_sel;

    wire [31:0] data_out;

    // DUT instantiation
    ahb_top uut (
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

    // Clock generation (10ns period)
    initial begin
        hclk = 0;
        forever #5 hclk = ~hclk;
    end

    // Stimulus
    initial begin
        // Initialize signals
        hresetn   = 0;
        enable    = 0;
        data_in_a = 0;
        data_in_b = 0;
        addr      = 0;
        wr        = 0;
        slave_sel = 2'b00;

        // Apply reset
        #20;
        hresetn = 1;

        // Test 1: Write operation to Slave 1
        #10;
        enable    = 1;
        data_in_a = 32'h0000_0005;
        data_in_b = 32'h0000_0003;
        addr      = 32'h1000_0000;
        wr        = 1;
        slave_sel = 2'b00;   // Select slave 1

        #20;
        enable    = 0;

        // Test 2: Write operation to Slave 2
        #20;
        enable    = 1;
        data_in_a = 32'h0000_00AA;
        data_in_b = 32'h0000_0001;
        addr      = 32'h2000_0000;
        wr        = 1;
        slave_sel = 2'b01;   // Select slave 2

        #20;
        enable = 0;

        // Test 3: Read operation from Slave 3
        #20;
        enable    = 1;
        addr      = 32'h3000_0000;
        wr        = 0;       // Read mode
        slave_sel = 2'b10;   // Select slave 3

        #30;
        enable = 0;

        // Test 4: Read operation from Slave 4
        #20;
        enable    = 1;
        addr      = 32'h4000_0000;
        wr        = 0;       // Read mode
        slave_sel = 2'b11;   // Select slave 4

        #30;
        enable = 0;

        // Finish simulation
        #50;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t | Slave=%0b | WR=%0b | Addr=%h | A=%h | B=%h | DataOut=%h",
                  $time, slave_sel, wr, addr, data_in_a, data_in_b, data_out);
    end

endmodule

