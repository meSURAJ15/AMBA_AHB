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
 input [31:0] hrdata,
 input hreadyout,
 input hresp,
 output [31:0] data_out

    );
    //signals for master
    wire [1:0] sel;
    wire [31:0]  haddr;
    wire hwrite;
    wire [3:0] hprot;
    wire [2:0] hsize;
    wire [2:0] hburst;
    wire [1:0] htrans;
    wire hmastclock;
    wire hready;
    wire hwdata;
   
    //signals for slave
    //slave 1
    wire [31:0] hrdata_1;
    wire hreadyout_1 ;
    wire hresp_1;
    
    
     //slave 2
       wire [31:0] hrdata_2;
       wire hreadyout_2 ;
       wire hresp_2;
       
       //slave 3
      wire [31:0] hrdata_3;
      wire hreadyout_3 ;
      wire hresp_3;
      
     //slave 4
     wire [31:0] hrdata_4;
     wire hreadyout_4 ;
     wire hresp_4;
     
     
     //signals for decoder
     wire hsel_1;
     wire hsel_2;
     wire hsel_3;
     wire hsel_4;
     
     //signal for mux
     wire [31:0] hrdata;
     wire hreadyout;
     wire hresp;
     
    
    
   
        // master decln
        ahb_master master(.hclk(hclk), .hresetn(hresetn), .enable(enable),
        .data_in_a(data_in_a),.data_in_b(data_in_b) , .addr(addr), 
        .wr(wr) , .hreadyout(hreadyout), .hresp(hresp), 
        .hrdata(hrdata), .slave_sel(slave_sel),
        
        .sel(sel) , .haddr(haddr) , .hsize(hsize),.hwrite(hwrite),
        .hburst(hburst), .hprot(hprot),.htrans(htrans), .hmastclock(hmastclock),
        .hready(hready), .hwdata(hwdata), .data_out(data_out) );
        
        //decoder instantiate
        
        decoder ahb_decoder(.sel(sel) , .hsel_1(hsel_1),.hsel_2(hsel_2), .hsel_3(hsel_3), .hsel_4(hsel_4));
        
        ahb_slave slave1 (.hclk(hclk), .hresetn(hresetn), .hsel(hsel_1), 
        .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst), 
        .hprot(hprot),.htrans(htrans), .hmastlock(hmastlock), .hready(hready),
        .hwdata(hwdata) ,.hreadyout(hreadyout_1), .hresp(hresp1) , .hrdata(hrdata_1)
         );
         
         
        ahb_slave slave2 (.hclk(hclk), .hresetn(hresetn), .hsel(hsel_2), 
                 .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst), 
                 .hprot(hprot),.htrans(htrans), .hmastlock(hmastlock), .hready(hready),
                 .hwdata(hwdata) ,.hreadyout(hreadyout_2), .hresp(hresp2) , .hrdata(hrdata_2)
                  );
                  
                  
         ahb_slave slave3 (.hclk(hclk), .hresetn(hresetn), .hsel(hsel_3), 
               .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst), 
               .hprot(hprot),.htrans(htrans), .hmastlock(hmastlock), .hready(hready),
               .hwdata(hwdata) ,.hreadyout(hreadyout_3), .hresp(hresp3) , .hrdata(hrdata_3)
                );
                    
       ahb_slave slave4 (.hclk(hclk), .hresetn(hrestn), .hsel(hsel_4), 
          .haddr(haddr), .hwrite(hwrite), .hsize(hsize), .hburst(hburst), 
          .hprot(hprot),.htrans(htrans), .hmastlock(hmastlock), .hready(hready),
          .hwdata(hwdata) ,.hreadyout(hreadyout_4), .hresp(hresp4) , .hrdata(hrdata_4)
           );
           
        multiplexer mux(.hrdata_1(hrdata_1),.hrdata_2(hrdata_2),.hrdata_3(hrdata_3),.hrdata_4(hrdata_4),
        .hreadyout_1(hreadyout_1),.hreadyout_2(hreadyout_2),.hreadyout_3(hreadyout_3), .hreadyout_4(hreadyout_4),
        .hresp1(hresp1),.hresp2(hresp2), .hresp3(hresp3),.hresp4(hresp4), .sel(sel),
        .hrdata(hrdata), .hreadyout(hreadyout) ,.hresp(hresp)
        
        );
        
        
        
         
        
        
    
    
endmodule
