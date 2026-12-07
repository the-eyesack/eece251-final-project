`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 06:51:33 PM
// Design Name: 
// Module Name: mod_5_counter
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


module mod_5_counter(
    input clk,
    input reset, 
    output wire [2:0] Q
    );

    wire [2:0] D;

    // D0
    wire not_q2;
    wire not_q0;
    not not0 (not_q2, Q[2]);
    not not1 (not_q0, Q[0]);
    and and0 (D[0], not_q2, not_q0);

    // D1
    xor xor0 (D[1], Q[0], Q[1]);

    // D2
    and and1 (D[2], Q[1], Q[0]);

    dff_reset bit0 (
        .in_D(D[0]),
        .in_CLK(clk),
        .data_out(Q[0]),
        .reset(reset)
    );

    dff_reset bit1 (
        .in_D(D[1]),
        .in_CLK(clk),
        .data_out(Q[1]),
        .reset(reset)
    );

    dff_reset bit2 (
        .in_D(D[2]),
        .in_CLK(clk),
        .data_out(Q[2]),
        .reset(reset)
    );

endmodule
