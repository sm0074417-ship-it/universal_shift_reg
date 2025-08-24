`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/24/2025 05:59:23 PM
// Design Name: 
// Module Name: universal_shift_reg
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
module univ_shift_reg   #(parameter N =4) 
(
input     wire            clk,
input     wire            rst_n,
input     wire            msb_in,
input     wire            lsb_in,
input     wire  [N-1:0]   in_par,
input     wire  [1:0]     s, //selctor 
output    wire  [N-1:0]   q //output
);

reg [N-1:0]q_next,q_reg;

always@(posedge clk ,negedge rst_n)
  begin
    if(!rst_n)
       begin	
        q_reg<=0;
       end
    else 
	   begin
	    q_reg<=q_next;
	   end
  end 
  
always@(*)
 begin
  case(s)
   2'b00  : q_next=q_reg;
   2'b01  : q_next={msb_in,q_reg[N-1:1]};
   2'b10  : q_next={q_reg[N-2:0],lsb_in};
   2'b11  : q_next=in_par; 
  default :q_next=q_reg; 
  endcase  

 end  
  
  assign q=q_reg;
  
endmodule