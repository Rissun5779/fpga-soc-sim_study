`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 08:01:50 PM
// Design Name: 
// Module Name: CompratorN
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


module CompratorN(
    input [1:0] A,
    input [1:0] B,
    output Gt,
    output Eq,
    output Ls
    );

    assign Gt = (A > B);
    assign Eq = (A == B);
    assign Ls = (A < B);
endmodule
