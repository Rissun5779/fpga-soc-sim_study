`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 05:29:02 PM
// Design Name: 
// Module Name: Comparator1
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


module Comparator1(
    input A,
    input B,
    output Gt,
    output Eq,
    output Ls
    );

    assign Gt = (A > B);
    assign Eq = (A == B);
    assign Ls = (A < B);
endmodule
