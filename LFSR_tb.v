`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/22/2025 01:33:37 PM
// Design Name: 
// Module Name: LFSR_tb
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


module LFSR_tb();

parameter N= 3;
reg clk_tb;
reg rst_n_tb;
wire [1:N] q_tb ;

//Instantuate devise under test 
LFSR #(.N(N)) DUT (
             .clk(clk_tb),
             .rst_n(rst_n_tb),
             .q(q_tb)
                      );

initial 
begin 
$dumpfile("lfsr.vcd"); // waveforms in this file      
$dumpvars;              // saves all waveforms   
clk_tb = 1'b0;

rst_n_tb=1'b0;
#2

rst_n_tb=1'b1;


repeat(2)@(negedge clk_tb);
wait (q_tb==1);
#20 $stop;
end  


//generate clock
always #5 clk_tb=~clk_tb;

endmodule
