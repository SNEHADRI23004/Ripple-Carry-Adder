`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2025 07:55:13 AM
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    input X,
    input Y,
    input Cin,
    output S,
    output Cout
    );
    wire x,y,z;
    xor(x,X,Y);
    xor(S,x,Cin);
    and(y,X,Y);
    and(z,x,Cin);
    or(Cout,y,z);
endmodule
