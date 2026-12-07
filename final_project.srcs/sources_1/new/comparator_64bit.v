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
    input [63:0] input_a, input_b,
    output bit_comparison_out
    );

    wire [15:0] match;

    comparator comp0  (.a(input_a[3:0]),   .b(input_b[3:0]),   .F(match[0]));
    comparator comp1  (.a(input_a[7:4]),   .b(input_b[7:4]),   .F(match[1]));
    comparator comp2  (.a(input_a[11:8]),  .b(input_b[11:8]),  .F(match[2]));
    comparator comp3  (.a(input_a[15:12]), .b(input_b[15:12]), .F(match[3]));
    comparator comp4  (.a(input_a[19:16]), .b(input_b[19:16]), .F(match[4]));
    comparator comp5  (.a(input_a[23:20]), .b(input_b[23:20]), .F(match[5]));
    comparator comp6  (.a(input_a[27:24]), .b(input_b[27:24]), .F(match[6]));
    comparator comp7  (.a(input_a[31:28]), .b(input_b[31:28]), .F(match[7]));
    comparator comp8  (.a(input_a[35:32]), .b(input_b[35:32]), .F(match[8]));
    comparator comp9  (.a(input_a[39:36]), .b(input_b[39:36]), .F(match[9]));
    comparator comp10 (.a(input_a[43:40]), .b(input_b[43:40]), .F(match[10]));
    comparator comp11 (.a(input_a[47:44]), .b(input_b[47:44]), .F(match[11]));
    comparator comp12 (.a(input_a[51:48]), .b(input_b[51:48]), .F(match[12]));
    comparator comp13 (.a(input_a[55:52]), .b(input_b[55:52]), .F(match[13]));
    comparator comp14 (.a(input_a[59:56]), .b(input_b[59:56]), .F(match[14]));
    comparator comp15 (.a(input_a[63:60]), .b(input_b[63:60]), .F(match[15]));

    and and1 ( bit_comparison_out, match[0],  match[1],  match[2],  match[3],
        match[4],  match[5],  match[6],  match[7],
        match[8],  match[9],  match[10], match[11],
        match[12], match[13], match[14], match[15]
    );
endmodule
