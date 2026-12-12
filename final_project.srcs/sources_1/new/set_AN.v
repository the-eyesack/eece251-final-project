`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 01:48:07 PM
// Design Name: 
// Module Name: set_AN
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: selects which of the 4 seven-segment display digits is currently lit based on the 2-bit input Q[1:0]
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module set_AN(
    input  wire [1:0] Q,
    output wire [3:0] AN
);

    wire not_Q1, not_Q0;
    not not0 (not_Q1, Q[1]);
    not not1 (not_Q0, Q[0]);

    // AN[0] = Q[1] | Q[0]
    or or0 (AN[0], Q[1], Q[0]);

    // AN[1] = ~(Q[1] ^ Q[0]) | (Q[1] & ~Q[0])
    wire AN1_left;
    wire AN1_left_A;
    xor xor0 (AN1_left_A, Q[1], Q[0]);
    not not2 (AN1_left, AN1_left_A);

    wire AN1_right;
    and and0 (AN1_right, Q[1], not_Q0);
    or  or1  (AN[1], AN1_left, AN1_right);
    
    // AN[2] = ~(Q[1] ^ Q[0]) | (~Q[1] & Q[0])
    wire AN2_right;
    and and1 (AN2_right, not_Q1, Q[0]);
    or  or2  (AN[2], AN1_left, AN2_right);

    // AN[3] = ~(Q[1] & Q[0])
    wire AN3_A;
    and and2 (AN3_A, Q[1], Q[0]);
    not not3 (AN[3], AN3_A);

endmodule