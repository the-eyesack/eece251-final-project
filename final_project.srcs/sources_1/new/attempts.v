`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:41:14 AM
// Design Name: 
// Module Name: attempts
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


module attempts(
    input M, input_correct, rst, clk, valid_submit, is_win_or_lose, 
    output submission_result, update_game_state,
    output wire [2:0] current_attempt
    );

    wire [2:0] d;
    
    wire input_incorrect;
    not not2(input_incorrect, input_correct);
    
    wire not_M;
    not not0(not_M, M);
    
    wire inv_rst; 
    not not3(inv_rst, rst);
    
    wire not_q2;
    not not1(not_q2, current_attempt[2]);

    wire not_q0;
    not not4(not_q0, current_attempt[0]);

    // d2
    assign d[2] = 1'b0;

    // d1
    wire q1_xor_q0;
    xor xor0(q1_xor_q0, current_attempt[1], current_attempt[0]);

    and and1(d[1], not_M, not_q2, q1_xor_q0, input_incorrect, inv_rst);

    // d0
    and and2(d[0], not_M, not_q2, not_q0, input_incorrect, inv_rst);

    // submission_result
    and and3(submission_result, not_M, input_correct, inv_rst);

    // update_game_state
    wire not_q2_and_q1_and_not_q0_and_input_incorrect;
    and and4(not_q2_and_q1_and_not_q0_and_input_incorrect, not_q2, current_attempt[1], not_q0, input_incorrect);

    wire subexp;
    or or2(subexp, input_correct, not_q2_and_q1_and_not_q0_and_input_incorrect );

    and and5 (update_game_state, subexp, not_M, inv_rst);

    wire ff_en;     

    or or1 (ff_en, M, valid_submit, rst);

    dff_en attempt_ff0 (
        .in_D(d[0]),
        .in_CLK(clk),
        .in_EN(ff_en),
        .data_out(current_attempt[0])
    );

    dff_en attempt_ff1 (
        .in_D(d[1]),
        .in_CLK(clk),
        .in_EN(ff_en),
        .data_out(current_attempt[1])
    );

    dff_en attempt_ff2 (
        .in_D(d[2]),
        .in_CLK(clk),
        .in_EN(ff_en),
        .data_out(current_attempt[2])
    );

endmodule
