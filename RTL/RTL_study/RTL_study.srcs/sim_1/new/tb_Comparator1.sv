`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 06:13:15 PM
// Design Name: 
// Module Name: tb_Comparator1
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
`timescale 1ns/1ps

module tb_Comparator1;
    logic A;
    logic B;
    logic Gt;
    logic Eq;
    logic Ls;

    Comparator1 uut (
        .A(A),
        .B(B),
        .Gt(Gt),
        .Eq(Eq),
        .Ls(Ls)
    );

    initial begin
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
        $finish;
    end
endmodule
