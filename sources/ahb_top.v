`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.08.2025 16:42:57
// Design Name: 
// Module Name: ahb_top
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

module ahb_top(
    input hclk,
    input hresetn,
    input enable,
    input [31:0] data_in_a,
    input [31:0] data_in_b,
    input [31:0] addr,
    input wr,
    input [1:0] slave_sel,

    output [31:0] data_out
);

    //signals for master
    wire [1:0] sel;
    wire [31:0] haddr;
    wire hwrite;
    wire [3:0] hprot;
    wire [2:0] hsize;
    wire [2:0] hburst;
    wire [1:0] htrans;
    wire hready;
    wire [31:0] hwdata;

    //signals for slave
    wire [31:0] hrdata_1, hrdata_2, hrdata_3, hrdata_4;
    wire hreadyout_1, hreadyout_2, hreadyout_3, hreadyout_4;
    wire hresp_1, hresp_2, hresp_3, hresp_4;

    //signals for decoder
    wire hsel_1, hsel_2, hsel_3, hsel_4;

    //signal for mux
    wire [31:0] hrdata;
    wire hreadyout;
    wire hresp;

    // master instantiation
    ahb_master master (
        .hclk(hclk), .hresetn(hresetn), .enable(enable),
        .data_in_a(data_in_a), .data_in_b(data_in_b), .addr(addr),
        .wr(wr), .hreadyout(hreadyout), .hresp(hresp),
        .hrdata(hrdata), .slave_sel(slave_sel),

        .sel(sel), .haddr(haddr), .hsize(hsize), .hwrite(hwrite),
        .hburst(hburst), .hprot(hprot), .htrans(htrans),
        .hready(hready), .hwdata(hwdata), .data_out(data_out)
    );

    // decoder instantiation
    decoder ahb_decoder(
        .sel(sel), .hsel_1(hsel_1), .hsel_2(hsel_2),
        .hsel_3(hsel_3), .hsel_4(hsel_4)
    );

    // slaves
    ahb_slave slave1 (
        .hclk(hclk), .hresetn(hresetn), .hsel(hsel_1),
        .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst),
        .hprot(hprot), .htrans(htrans), .hmastlock(1'b0), .hready(hready),
        .hwdata(hwdata), .hreadyout(hreadyout_1), .hresp(hresp_1), .hrdata(hrdata_1)
    );

    ahb_slave slave2 (
        .hclk(hclk), .hresetn(hresetn), .hsel(hsel_2),
        .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst),
        .hprot(hprot), .htrans(htrans), .hmastlock(1'b0), .hready(hready),
        .hwdata(hwdata), .hreadyout(hreadyout_2), .hresp(hresp_2), .hrdata(hrdata_2)
    );

    ahb_slave slave3 (
        .hclk(hclk), .hresetn(hresetn), .hsel(hsel_3),
        .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst),
        .hprot(hprot), .htrans(htrans), .hmastlock(1'b0), .hready(hready),
        .hwdata(hwdata), .hreadyout(hreadyout_3), .hresp(hresp_3), .hrdata(hrdata_3)
    );

    ahb_slave slave4 (
        .hclk(hclk), .hresetn(hresetn), .hsel(hsel_4),
        .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst),
        .hprot(hprot), .htrans(htrans), .hmastlock(1'b0), .hready(hready),
        .hwdata(hwdata), .hreadyout(hreadyout_4), .hresp(hresp_4), .hrdata(hrdata_4)
    );

    // mux
    multiplexer mux(
        .hrdata_1(hrdata_1), .hrdata_2(hrdata_2), .hrdata_3(hrdata_3), .hrdata_4(hrdata_4),
        .hreadyout_1(hreadyout_1), .hreadyout_2(hreadyout_2), .hreadyout_3(hreadyout_3), .hreadyout_4(hreadyout_4),
        .hresp1(hresp_1), .hresp2(hresp_2), .hresp3(hresp_3), .hresp4(hresp_4),
        .sel(sel), .hrdata(hrdata), .hreadyout(hreadyout), .hresp(hresp)
    );

endmodule


