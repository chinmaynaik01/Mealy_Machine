`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 07:17:38 PM
// Design Name: Meanly FSM
// Module Name: Mealy_machine
// Project Name: Mealy Machine to detect "001"
// Target Devices: 
// Tool Versions: 
// Description: Designing a Mealy Machine for the detect of  sequence 001
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Mealy_machine(detect,inp,clk,reset);
  input inp,clk,reset;
  output reg detect;
  
  parameter s0=2'b00, s1=2'b01, s2=2'b10;
  reg [1:0] pre_state, next_state;
  
  always @(posedge clk)
  if(reset)
     pre_state<=s0;
     else
     pre_state<=next_state;
     
   always@(inp,pre_state)
   case(pre_state)
   s0: if(inp) next_state=s0;
        else  next_state=s1;
    s1: if(inp) next_state=s0;
        else next_state=s2;
    s2: if(inp) next_state=s0;
        else next_state=s2;
    default: next_state=s0;
    endcase
    
  always @(inp, pre_state)
      case(pre_state)
        s0:detect=0;
        s1: detect=0;
        s2: if(inp) detect=1;
            else  detect =0;
        default :detect=0;
      endcase   
    
endmodule
