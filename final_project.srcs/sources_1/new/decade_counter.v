`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 05:34:13 PM
// Design Name: 
// Module Name: decade_counter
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


module decade_counter(
    input clk,
    input reset, 
    output wire [3:0] Q
    );

    wire [3:0] D;

    // D0
    not not0 (D[0], Q[0]);

    // D1
    wire not_q3;
    wire xor_q0q1;

    not not2 (not_q3, Q[3]);
    xor xor0 (xor_q0q1, Q[1], Q[0]);
    and and4 (D[1], not_q3, xor_q0q1);
    
    // D2
    wire and_q1_q0;
    and and0 (and_q1_q0, Q[1], Q[0]);
    xor xor1 (D[2], Q[2], and_q1_q0);

    // D3
    wire and_q3_not_q0;
    wire not_q0;
    not not1 (not_q0, Q[0]);
    and and2 (and_q3_not_q0, Q[3], not_q0);
    wire and_q2_q1_q0;
    and and3 (and_q2_q1_q0, Q[2], Q[1], Q[0]);
    or or0 (D[3], and_q3_not_q0, and_q2_q1_q0);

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

    dff_reset bit3 (
        .in_D(D[3]),
        .in_CLK(clk),
        .data_out(Q[3]),
        .reset(reset)
    );

endmodule
