`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/22/2025 11:14:33 AM
// Design Name: 
// Module Name: LFSR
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
module LFSR #(parameter N =3  )
(
 input  wire clk,
 input  wire rst_n,
 output wire [1:N] q 
    );
  wire taps;  
  reg [1:N] q_reg,q_next;  
 always@(posedge clk , negedge rst_n )    
    begin 
     if(!rst_n) 
       begin 
        q_reg<='d1;
       end 
     else 
      q_reg<=q_next;
    end 
    
      always@(taps,q_reg)
                begin 
                 q_next={taps ,q_reg[1:N-1]};
                end
                
            
      assign q=q_reg;
      //N=3
      assign taps=q[2]^q[3]; 
      
      
endmodule
