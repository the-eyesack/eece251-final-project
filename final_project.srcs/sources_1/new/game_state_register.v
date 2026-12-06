`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 09:51:33 PM
// Design Name: 
// Module Name: game_state_register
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


module game_state_register(
    input s, u, rst,
    output wire [3:0] q,
    output M
    );

    wire [3:0] d;
    wire [3:0] d_and_reset;
    wire [3:0] not_q;
    wire not_s;

    not not0(not_q[0], q[0]);
    not not1(not_q[1], q[1]);
    not not2(not_q[2], q[2]);
    not not3(not_q[3], q[3]);
    not not4(not_s, s);
    
    // d0
    wire q3_xnor_q2, d0_right;
    wire notq1_and_nots;
    
    and and0 (notq1_and_nots, not_q[1], not_s);
    xnor xnor0 (q3_xnor_q2, q[3], q[2]);
    and and1(d0_right, notq1_and_nots, q3_xnor_q2);
    and and2(d[0], not_q[0], d0_right);

    // d1
    wire q1_xor_q0, q3_and_q2, not_q3_and_q2, q3_xor_q2, d1_left, d1_middle, d1_right;

    xor xor0 (q1_xor_q0, q[1], q[0]);
    and and3 (q3_and_q2, q[3], q[2]);
    not not5 (not_q3_and_q2, q3_and_q2);
    and and4 (d1_left, q1_xor_q0, not_q3_and_q2);

    xor xor1 (q3_xor_q2, q[3], q[2]);
    and and5 (d1_middle, q3_xnor_q2, not_q[1], not_q[0], not_s);

    and and6 (d1_right, q[3], q[2], not_q[1], q[0]);

    or or0 (d[1], d1_left, d1_middle, d1_right);

    // d2 TODO: CHECK 
    wire d2_left, d2_right, d2_left_b, d2_left_or, q1_and_q0, q3_xor_q0, q1_nand_q0, d2_right_and, d2_right_or;

    xor  xor2 (q3_xor_q0, q[3], q[0]);
    and  and7 (q1_and_q0, q[1], q[0]);
    and  and8 (d2_left_b, not_q[1], not_s, q3_xor_q0);
    or   or1  (d2_left_or, q1_and_q0, d2_left_b);
    and  and9 (d2_left, not_q[2], d2_left_or);

    nand nand0 (q1_nand_q0, q[1], q[0]);
    and  and10 (d2_right_and, not_q[3], q1_nand_q0);
    or   or2   (d2_right_or, q[3], d2_right_and);
    and  and11 (d2_right, q[2], d2_right_or);

    or   or3   (d[2], d2_left, d2_right);

    // d3
    wire d3_middle, d3_right, q2_xor_q0;
    
    xor xor3 (q2_xor_q0, q[2], q[0]);
    and and12 (d3_right, not_s, not_q[1], q2_xor_q0);

    and and13 (d3_middle, q[2], q[1], q[0]);
    or or4 (d[3], q[3], d3_middle, d3_right);

    wire not_rst;
    not not6 (not_rst, rst);
    and (d_and_reset[0], not_rst, d[0]);
    and (d_and_reset[1], not_rst, d[1]);
    and (d_and_reset[2], not_rst, d[2]);
    and (d_and_reset[3], not_rst, d[3]);
    
    // M
    wire M_left, M_middle, M_right;
    
    wire q1_or_not_q0;
    or or5 (q1_or_not_q0, q[1], not_q[0]);
    and and14 (M_left, q1_or_not_q0, not_q[3], not_q[2]);

    wire q1_or_q0;
    or or6 (q1_or_q0, q[1], q[0]);
    and and15 (M_middle, q1_or_q0, q3_xor_q2);

    wire NOT_q1_or_q0;
    not not7 (NOT_q1_or_q0, q1_or_q0);
    and and16 (M_right, q[3], q[2], NOT_q1_or_q0);

    or or7 (M, M_left, M_middle, M_right);

    dff_en ff0(
        .in_D (d_and_reset[0]),
        .in_CLK (clk),
        .in_EN (u),
        .data_out (q[0])
    );

    dff_en ff1(
        .in_D (d_and_reset[1]),
        .in_CLK (clk),
        .in_EN (u),
        .data_out (q[1])
    );

    dff_en ff2(
        .in_D (d_and_reset[2]),
        .in_CLK (clk),
        .in_EN (u),
        .data_out (q[2])
    );

    dff_en ff3(
        .in_D (d_and_reset[3]),
        .in_CLK (clk),
        .in_EN (u),
        .data_out (q[3])
    );

endmodule
