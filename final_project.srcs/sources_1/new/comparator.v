`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 02:36:06 PM
// Design Name: 
// Module Name: comparator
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


module comparator(
    input [3:0] a, b,   
    output F
    );

    wire comp_0, comp_1, comp_2, comp_3;
    xnor xnor0 (comp_0, a[0], b[0]);
    xnor xnor1 (comp_1, a[1], b[1]);
    xnor xnor2 (comp_2, a[2], b[2]);
    xnor xnor3 (comp_3, a[3], b[3]);
    and and1 (F, comp_0, comp_1, comp_2, comp_3);
endmodule
