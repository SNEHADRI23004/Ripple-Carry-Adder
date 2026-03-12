`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2025 07:55:13 AM
// Design Name: 
// Module Name: ripple_carry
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


module ripple_carry(
    input [3:0] A,
    input [3:0] B,
    output [3:0] S,
    output COUT
    );
    wire c1,c2,c3;
    half_adder H1(.Sa(S[0]),.C(c1),.A(A[0]),.B(B[0]));
    full_adder F1(.S(S[1]),.Cout(c2),.X(A[1]),.Y(B[1]),.Cin(c1));
    full_adder F2(.S(S[2]),.Cout(c3),.X(A[2]),.Y(B[2]),.Cin(c2));
    full_adder F3(.S(S[3]),.Cout(COUT),.X(A[3]),.Y(B[3]),.Cin(c3));
endmodule
