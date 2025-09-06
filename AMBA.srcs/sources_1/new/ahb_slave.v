`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: mybytes
// Engineer: SURAJ
// 
// Create Date: 27.08.2025 18:11:37
// Design Name: 
// Module Name: ahb_slave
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


module ahb_slave(

input hclk,
input hresetn,
input hsel,
input [31:0] haddr,
input hwrite,
input [2:0] hsize,
input [2:0] hburst,
input [3:0] hprot,
input [1:0] htrans,
input hready,
input hmastclock,
input [31:0] hwdata,

output reg  hreadyout,
output reg hresp,
output reg [31:0]  hrdata
    );
    
    reg [31:0] mem [31:0] ;
    reg [4:0] waddr;
    reg [4:0] raddr;
    reg [1:0]  state;
    reg [1:0] next;
    
    parameter IDLE = 2'b00;
    parameter S1 = 2'b01 ;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;
    reg single_flag;
    reg incr_flag;
    reg incr4_flag;
    reg incr8_flag;
    reg wrap4_flag;
    reg wrap8_flag;
    reg incr16_flag;
    reg wrap16_flag;
    
    
    
    
  
  always @(posedge (hclk)) begin
  
     if (hresetn == 1'b0) state <= IDLE ;
     else state <= next;
  end
  
  always @(posedge hclk) begin
  
    case (state) 
        IDLE : begin
            single_flag = 1'b0;
            incr_flag = 1'b0;
            wrap4_flag = 1'b0;
            wrap8_flag = 1'b0;
            incr4_flag = 1'b0;
            incr16_flag = 1'b0;
            
            
            if(hsel == 1'b1) next = S1;
            else next = IDLE;
            
        end
        S1 : begin
        
            case(hburst)
            //single burst transfer
            3'b000 : begin
                    single_flag = 1'b1;
                    incr_flag = 1'b0;
                    wrap4_flag = 1'b0;
                    wrap8_flag = 1'b0;
                    wrap16_flag = 1'b0;
                    incr4_flag = 1'b0;
                    incr8_flag = 1'b0;
                    incr16_flag = 1'b0;
                     end
            3'b001 : begin
                     single_flag = 1'b0;
                     incr_flag = 1'b1;
                     wrap4_flag = 1'b0;
                     wrap8_flag = 1'b0;
                     wrap16_flag = 1'b0;
                     incr4_flag = 1'b0;
                     incr8_flag = 1'b0;
                     incr16_flag = 1'b0;
                      end
            3'b010 : begin
                      single_flag = 1'b0;
                      incr_flag = 1'b0;
                      wrap4_flag = 1'b1;
                      wrap8_flag = 1'b0;
                      wrap16_flag = 1'b0;
                      incr4_flag = 1'b0;
                      incr8_flag = 1'b0;
                      incr16_flag = 1'b0;
                      end
             3'b011 : begin
                    single_flag = 1'b0;
                    incr_flag = 1'b0;
                    wrap4_flag = 1'b0;
                    wrap8_flag = 1'b0;
                    wrap16_flag = 1'b0;
                    incr4_flag = 1'b1;
                    incr8_flag = 1'b0;
                    incr16_flag = 1'b0;
                     end
              3'b100 : begin
                   single_flag = 1'b0;
                   incr_flag = 1'b0;
                   wrap4_flag = 1'b0;
                   wrap8_flag = 1'b1;
                   wrap16_flag = 1'b0;
                   incr4_flag = 1'b0;
                   incr8_flag = 1'b0;
                   incr16_flag = 1'b0;
                end      
                
               3'b101 : begin
                   single_flag = 1'b0;
                   incr_flag = 1'b0;
                   wrap4_flag = 1'b0;
                   wrap8_flag = 1'b0;
                   wrap16_flag = 1'b0;
                   incr4_flag = 1'b0;
                   incr8_flag = 1'b1;
                   incr16_flag = 1'b0;
                end 
               3'b110 : begin
                    single_flag = 1'b0;
                    incr_flag = 1'b0;
                    wrap4_flag = 1'b0;
                    wrap8_flag = 1'b0;
                    wrap16_flag = 1'b1;
                    incr4_flag = 1'b0;
                    incr8_flag = 1'b0;
                    incr16_flag = 1'b0;
                 end 
                 3'b111 : begin
                     single_flag = 1'b0;
                     incr_flag = 1'b0;
                     wrap4_flag = 1'b0;
                     wrap8_flag = 1'b0;
                     wrap16_flag = 1'b0;
                     incr4_flag = 1'b0;
                     incr8_flag = 1'b0;
                     incr16_flag = 1'b1;
                  end 
               default :   begin
                   single_flag = 1'b0;
                   incr_flag = 1'b0;
                   wrap4_flag = 1'b0;
                   wrap8_flag = 1'b0;
                   wrap16_flag = 1'b0;
                   incr4_flag = 1'b0;
                   incr8_flag = 1'b0;
                   incr16_flag = 1'b0;
                end
              
            endcase
            
            
            
            if(hwrite == 1'b1 && hready == 1'b1 ) next = S2;
            else if (hwrite == 1'b0 && hready == 1'b1 )next = S3;
            else next = S1;
            
        end
        
        
        S2 : begin
        
             case(hburst)
             3'b000 : next = hsel ? S1 : IDLE;
             3'b001 : next = S2;
             3'b010 : next = S2;
             3'b011 : next = S2;
             3'b100 : next = S2;
             3'b101 : next = S2;
             3'b110 : next = S2;
             3'b111 : next = S2;
             
             default : next = hsel? S1 : IDLE;
             
             endcase
             end
             
             
         S3 : begin
                     
              case(hburst)
              3'b000 : next = hsel ? S1 : IDLE;
              3'b001 : next = S3;
              3'b010 : next = S3;
              3'b011 : next = S3;
              3'b100 : next = S3;
              3'b101 : next = S3;
              3'b110 : next = S3;
              3'b111 : next = S3;
              
              default : next = hsel? S1 : IDLE;
              
              endcase
              end
              default : next = IDLE;
    endcase
  end
  
  
  always @(posedge hclk) begin
  //reset === 0
        if (hresetn == 1'b0) begin
        
                hreadyout <= 1'b0;
                hrdata <= 1'b0;
                waddr <= waddr ;
                raddr <= raddr;
                
        end
        else begin
             case (next)  
                IDLE : begin
                     
                     hreadyout<= 1'b0;
                     hresp <= 1'b0;
                     hrdata <= hrdata;
                     waddr <= waddr;
                     raddr <= raddr;
                     
                end
                
                S1 : begin
                                     
                     hreadyout<= 1'b0;
                     hresp <= 1'b0;
                     hrdata <= hrdata;
                     waddr <= haddr;
                     raddr <= haddr;
                     
                end
                
                 S2 : begin
                 //flags concatenation
                    case({single_flag , incr_flag , wrap4_flag,incr4_flag,wrap8_flag,incr8_flag,wrap16_flag,incr16_flag})
                        //single transfer 
                         8'b1000_0000 : begin
                                 hreadyout<= 1'b1;
                                 hresp <= 1'b0;
                                 mem[waddr] <= hwdata;
                                 
                         end     
                         
                         //incrementing 
                          8'b0100_0000 : begin
                                  hreadyout<= 1'b0;
                                  hresp <= 1'b0;
                                  mem[waddr] <= hwdata;
                                  waddr <= waddr + 1'b1;
                          end  
                          //wrap4
                            8'b0010_0000 : begin
                                    hreadyout<= 1'b1;
                                    hresp <= 1'b0;
                                    if(waddr <(haddr + 2'd3)) begin //start from from 4 na d go to 7 wrapping is 6
                                    waddr <= waddr + 1'b1;
                                    end
                                    else begin
                                    mem[waddr] <= hwdata;
                                    waddr <= haddr ;
                                    end    
                           end  
                                
                           //incr4
                            8'b0001_0000 : begin
                                  hreadyout<= 1'b1;
                                  hresp <= 1'b0;
                                  mem[waddr] <= hwdata;
                                  waddr <= waddr + 1'b1;
                                    
                           end  
                           
                          //wrap8 
                          8'b0000_1000 : begin
                              hreadyout<= 1'b1;
                              hresp <= 1'b0;
                                if(waddr <(haddr + 3'd7)) begin
                                  mem[waddr] <= hwdata;
                                  waddr <= waddr + 1'b1;
                                  end
                                  else begin
                                  mem[waddr] <= hwdata;
                                  waddr <= haddr ;
                                  end  
                         end  
                         
                         //incr8
                         8'b0000_0100 : begin
                               hreadyout<= 1'b1;
                               hresp <= 1'b0;
                               mem[waddr] <= hwdata;
                               waddr <= waddr + 1'b1;
                                 
                        end 
                        //wrap 16
                        8'b0000_0010 : begin
                              hreadyout<= 8'b1;
                              hresp <= 1'b0;
                                if(waddr <(haddr + 4'd15)) begin
                                  mem[waddr] <= hwdata;
                                  waddr <= waddr + 1'b1;
                                  end
                                  else begin
                                  mem[waddr] <= hwdata;
                                  waddr <= haddr ;
                                  end  
                         end  
                         //incr 16
                         8'b0000_0001 : begin
                            hreadyout<= 1'b1;
                            hresp <= 1'b0;
                            mem[waddr] <= hwdata;
                            waddr <= waddr + 1'b1;      
                       end 
                       
                       default : begin
                           hreadyout <= 1'b1;
                           hresp <= 1'b0;
                       end
                         
                  endcase       
                    
                
               end
                S3 : begin //read
                               //flags concatenation
                                  case({single_flag , incr_flag , wrap4_flag,incr4_flag,wrap8_flag,incr8_flag,wrap16_flag,incr16_flag})
                                      //single transfer 
                                       8'b1000_0000 : begin
                                               hreadyout<= 1'b1;
                                               hresp <= 1'b0;
                                               mem[raddr] <= hrdata;
                                               
                                       end     
                                       
                                       //incrementing 
                                        8'b0100_0000 : begin
                                                hreadyout<= 1'b0;
                                                hresp <= 1'b0;
                                                mem[raddr] <= hrdata;
                                                raddr <= raddr + 1'b1;
                                        end  
                                        //wrap4
                                          8'b0010_0000 : begin
                                                  hreadyout<= 1'b1;
                                                  hresp <= 1'b0;
                                                  if(raddr <(haddr + 2'd3)) begin //start from from 4 na d go to 7 wrapping is 6
                                                  raddr <= raddr + 1'b1;
                                                  end
                                                  else begin
                                                  mem[raddr] <= hrdata;
                                                  raddr <= raddr ;
                                                  end    
                                         end  
                                              
                                         //incr4
                                          8'b0001_0000 : begin
                                                hreadyout<= 1'b1;
                                                hresp <= 1'b0;
                                                mem[raddr] <= hrdata;
                                                raddr <= raddr + 1'b1;
                                                  
                                         end  
                                         
                                        //wrap8 
                                        8'b0000_1000 : begin
                                            hreadyout<= 1'b1;
                                            hresp <= 1'b0;
                                              if(raddr <(raddr + 3'd7)) begin
                                                mem[raddr] <= hrdata;
                                                raddr <= raddr + 1'b1;
                                                end
                                                else begin
                                                mem[raddr] <= hrdata;
                                                raddr <= haddr ;
                                                end  
                                       end  
                                       
                                       //incr8
                                       8'b0000_0100 : begin
                                             hreadyout<= 1'b1;
                                             hresp <= 1'b0;
                                             mem[waddr] <= hrdata;
                                             raddr <= raddr + 1'b1;
                                               
                                      end 
                                      //wrap 16
                                      8'b0000_0010 : begin
                                            hreadyout<= 8'b1;
                                            hresp <= 1'b0;
                                              if(raddr <(haddr + 4'd15)) begin
                                                mem[raddr] <= hrdata;
                                                raddr <= raddr + 1'b1;
                                                end
                                                else begin
                                                mem[raddr] <= hrdata;
                                                raddr <= haddr ;
                                                end  
                                       end  
                                       //incr 16
                                       8'b0000_0001 : begin
                                          hreadyout<= 1'b1;
                                          hresp <= 1'b0;
                                          mem[raddr] <= hrdata;
                                          raddr <= raddr + 1'b1;      
                                     end 
                                     
                                     default : begin
                                         hreadyout <= 1'b1;
                                         hresp <= 1'b0;
                                     end
                                       
                                endcase       
                                  
                             end
               default : begin
               hreadyout <= 1'b0;
               hresp <= 1'b0;
               waddr <= waddr;
               raddr <= raddr;
               end
               
             endcase
        end
  
  end
  
  
  
    
endmodule
