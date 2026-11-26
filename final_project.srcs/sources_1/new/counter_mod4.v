`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 01:43:10 PM
// Design Name: 
// Module Name: counter_mod4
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


module counter_mod4(
    input clk,
    output wire [1:0] Q
    );
    
    wire [1:0] D;
    
    // d0
    not not0 (D[0], Q[0]);

    // d1
    xor xor0 (D[1], Q[0], Q[1]);

    dff bit0 (
        .in_D(D[0]),
        .in_CLK(clk),
        .data_out(Q[0])
    );

    dff bit1 (
        .in_D(D[1]),
        .in_CLK(clk),
        .data_out(Q[1])
    );

endmodule
