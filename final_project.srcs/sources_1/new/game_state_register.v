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
    input clk, submission_result, u, rst, begin_button, 
    output wire [3:0] q,
    output wire [1:0] p, current_page,
    output M, 
    output wire not_begun
    );

    wire [3:0] d;
    wire [3:0] d_and_reset;
    wire [3:0] not_q;
    wire not_s;

    not not0(not_q[0], q[0]);
    not not1(not_q[1], q[1]);
    not not2(not_q[2], q[2]);
    not not3(not_q[3], q[3]);
    not not4(not_s, submission_result);
  
    //begin state logic  
    wire begin_button_debounced, begun, not_rst, d_begun, en_begun;
    not notbegun (not_begun, begun);
    not not6     (not_rst, rst);

    debouncer debouncer0 (
        .clk(clk),
        .PB(begin_button),
        .PB_up(begin_button_debounced)
    );

    and and_begun_d  (d_begun, begin_button_debounced, not_rst);
    or  or_begun_en  (en_begun, not_begun, rst);

    dff_en dff_begun (
        .in_D     (d_begun),
        .in_CLK   (clk),
        .in_EN    (en_begun),
        .data_out (begun)
    );

    // Shared helper terms
    wire q3_xnor_q2, not_q1_and_not_s, s0_jump_0001_1101;
    xnor xnor0 (q3_xnor_q2, q[3], q[2]);
    and  and0  (not_q1_and_not_s, not_q[1], not_s);
    // (not_q[1] & not_s & (q[3] ~^ q[2]))
    and and1 (s0_jump_0001_1101, not_q1_and_not_s, q3_xnor_q2, q[0]);
    
    wire q3_and_q2, q3_and_q2_and_q1;
    and and2 (q3_and_q2, q[3], q[2]);
    and and3 (q3_and_q2_and_q1, q3_and_q2, q[1]);

    wire [3:0] d_prebegun;
    // d0 = not_q[0] + (not_q[1] & not_s & (q[3] ~^ q[2])) + (q[3] & q[2] & q[1])
    or  or_d0 (d_prebegun[0], not_q[0], s0_jump_0001_1101, q3_and_q2_and_q1);

    // d1 = ((q[1] ^ q[0]) & ~(q[3] & q[2])) + (not_q[1] & not_s & (q[3] ~^ q[2])) + (q[3] & q[2] & q[0]) + (q[3] & q[2] & q[1])
    wire q1_xor_q0, not_q3_and_q2, d1_left, d1_win;
    xor xor0 (q1_xor_q0, q[1], q[0]);
    not not5 (not_q3_and_q2, q3_and_q2);
    and and4 (d1_left, q1_xor_q0, not_q3_and_q2);
    and and5 (d1_win, q3_and_q2, q[0]);
    
    wire s0_jump_0100_1000;
    and and_d1_fail (s0_jump_0100_1000, q3_xor_q2, not_q1_and_not_s, not_q[0]);
    or or_d1 (d_prebegun[1], d1_left, s0_jump_0001_1101, d1_win, q3_and_q2_and_q1, d3_right, s0_jump_0100_1000);

    // d2 = (not_q[2] & ((q[1] & q[0]) + (not_q[1] & not_s & (q[3] ^ q[0])))) + (q[2] & (q[3] + ~(q[1] & q[0])))
    wire d2_left, d2_right, d2_left_b, d2_left_or, q1_and_q0, q3_xor_q0, q1_nand_q0, d2_right_or;
    xor  xor1  (q3_xor_q0, q[3], q[0]);
    and  and7  (q1_and_q0, q[1], q[0]);
    and  and8  (d2_left_b, not_q1_and_not_s, q3_xor_q0);
    or   or1   (d2_left_or, q1_and_q0, d2_left_b);
    and  and9  (d2_left, not_q[2], d2_left_or);

    nand nand0 (q1_nand_q0, q[1], q[0]);
    or   or2   (d2_right_or, q[3], q1_nand_q0);
    and  and11 (d2_right, q[2], d2_right_or);
    or   or3   (d_prebegun[2], d2_left, d2_right);

    // d3 = q[3] + (q[2] & q[1] & q[0]) + (not_q[3] & not_q[1] & not_s & (q[2] ^ q[0]))
    wire d3_middle, d3_right, q2_xor_q0;
    xor xor2  (q2_xor_q0, q[2], q[0]);
    and and12 (d3_right, not_q[3], not_q1_and_not_s, q2_xor_q0);
    and and13 (d3_middle, q[2], q[1], q[0]);
    or  or4   (d_prebegun[3], q[3], d3_middle, d3_right);

    and and_d0 (d[0], d_prebegun[0], begun);
    and and_d1 (d[1], d_prebegun[1], begun);
    and and_d2 (d[2], d_prebegun[2], begun);
    and and_d3 (d[3], d_prebegun[3], begun);

    // Reset

    and r0 (d_and_reset[0], not_rst, d[0]);
    and r1 (d_and_reset[1], not_rst, d[1]);
    and r2 (d_and_reset[2], not_rst, d[2]);
    and r3 (d_and_reset[3], not_rst, d[3]);
    
    // M
    wire M_left, M_middle, M_right;
    wire q1_or_not_q0, q1_or_q0, NOT_q1_or_q0, q3_xor_q2;

    or  or5   (q1_or_not_q0, q[1], not_q[0]);
    and and14 (M_left, q1_or_not_q0, not_q[3], not_q[2]);

    xor xor3  (q3_xor_q2, q[3], q[2]);
    or  or6   (q1_or_q0, q[1], q[0]);
    and and15 (M_middle, q1_or_q0, q3_xor_q2);

    not not7  (NOT_q1_or_q0, q1_or_q0);
    and and16 (M_right, q[3], q[2], NOT_q1_or_q0);

    wire M_unbegun;
    or  or7     (M_unbegun, M_left, M_middle, M_right);
    and and_m   (M, M_unbegun, begun);

    // pages
    
    // p[1]
    wire p1_left;
    and and17 (p1_left, not_q[3], q[2], q1_or_q0);
    or or8 (p[1], p1_left, q[3]);

    // p[0]

    wire not_q3_and_not_q2_and_q1, not_q3_and_q2_and_not_q1_and_not_q0;
    
    and and18 (not_q3_and_not_q2_and_q1, not_q[3],not_q[2], q[1]);
    and and19 (not_q3_and_q2_and_not_q1_and_not_q0, not_q[3],q[2], not_q[1], not_q[0]);

    wire q3_and_q2_and_not_q1;
    and and20 (q3_and_q2_and_not_q1, q[3], q[2], not_q[1]);

    wire q3_and_not_q2_and_q1_or_q0;
    and and21 (q3_and_not_q2_and_q1_or_q0, q[3], not_q[2], q1_or_q0);
    
    or or9 (p[0], not_q3_and_not_q2_and_q1, not_q3_and_q2_and_not_q1_and_not_q0, q3_and_q2_and_not_q1, q3_and_not_q2_and_q1_or_q0);

    // current_page[0] (c[0])
    wire c0_left, c0_right, q2_xor_q1;
    xor xor4 (q2_xor_q1, q[2], q[1]);
    and and22 (c0_left, not_q[3], q[1], q2_xor_q0);
    and and23 (c0_right, q[3], not_q[0], q2_xor_q1);
    or  or10 (current_page[0], c0_left, c0_right); 

    // current_page[1] (c[1])
    wire c1_left, c1_right;
    and and24 (c1_left, q[1], q[0], q3_xor_q2);
    and and25 (c1_right, q[3], q[2], not_q[1], not_q[0]);
    or  or11 (current_page[1], c1_left, c1_right);

    wire u_or_reset;
    or or12 (u_or_reset, u, rst);
    dff_en ff0 (.in_D(d_and_reset[0]), .in_CLK(clk), .in_EN(u_or_reset), .data_out(q[0]));
    dff_en ff1 (.in_D(d_and_reset[1]), .in_CLK(clk), .in_EN(u_or_reset), .data_out(q[1]));
    dff_en ff2 (.in_D(d_and_reset[2]), .in_CLK(clk), .in_EN(u_or_reset), .data_out(q[2]));
    dff_en ff3 (.in_D(d_and_reset[3]), .in_CLK(clk), .in_EN(u_or_reset), .data_out(q[3]));

endmodule