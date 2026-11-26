`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 02:22:28 PM
// Design Name: 
// Module Name: comparator_64bit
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


module comparator_64bit(
input  [63:0] a, b,
    output        F
    );

    wire [15:0] match;

    comparator comp0  (.a(a[3:0]),   .b(b[3:0]),   .F(match[0]));
    comparator comp1  (.a(a[7:4]),   .b(b[7:4]),   .F(match[1]));
    comparator comp2  (.a(a[11:8]),  .b(b[11:8]),  .F(match[2]));
    comparator comp3  (.a(a[15:12]), .b(b[15:12]), .F(match[3]));
    comparator comp4  (.a(a[19:16]), .b(b[19:16]), .F(match[4]));
    comparator comp5  (.a(a[23:20]), .b(b[23:20]), .F(match[5]));
    comparator comp6  (.a(a[27:24]), .b(b[27:24]), .F(match[6]));
    comparator comp7  (.a(a[31:28]), .b(b[31:28]), .F(match[7]));
    comparator comp8  (.a(a[35:32]), .b(b[35:32]), .F(match[8]));
    comparator comp9  (.a(a[39:36]), .b(b[39:36]), .F(match[9]));
    comparator comp10 (.a(a[43:40]), .b(b[43:40]), .F(match[10]));
    comparator comp11 (.a(a[47:44]), .b(b[47:44]), .F(match[11]));
    comparator comp12 (.a(a[51:48]), .b(b[51:48]), .F(match[12]));
    comparator comp13 (.a(a[55:52]), .b(b[55:52]), .F(match[13]));
    comparator comp14 (.a(a[59:56]), .b(b[59:56]), .F(match[14]));
    comparator comp15 (.a(a[63:60]), .b(b[63:60]), .F(match[15]));

    and and1 ( F, match[0],  match[1],  match[2],  match[3],
        match[4],  match[5],  match[6],  match[7],
        match[8],  match[9],  match[10], match[11],
        match[12], match[13], match[14], match[15]
    );
endmodule
