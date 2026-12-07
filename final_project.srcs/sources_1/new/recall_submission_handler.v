`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 10:16:43 AM
// Design Name: 
// Module Name: recall_submission_handler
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


module recall_submission_handler(
    input [63:0] saved_answer_values, recall_all_bits_out,
    input submit_button, M, rst, clk, is_not_win_or_lose,
    output update_game_state, submission_result,
    output [2:0] led_out
    );

    wire submit_debounced;
    debouncer debouncer1 (
        .clk(clk),
        .PB(submit_button),
        .PB_up(submit_debounced)
    );
    
    wire valid_submit, not_M, is_match;
    not not1 (not_M, M);

    and and0 (valid_submit, submit_debounced, not_M, is_not_win_or_lose);

    comparator_64bit comparator0 (
        .input_a(saved_answer_values),
        .input_b(recall_all_bits_out),
        .bit_comparison_out(is_match)
    );

    wire attempt_based_update_game_state;
    attempts attempts0 (
        .M (M),
        .valid_submit (valid_submit),
        .input_correct (is_match),
        .rst (rst),
        .clk (clk),
        .is_win_or_lose (is_win_or_lose),
        // OUT
        .update_game_state (attempt_based_update_game_state),
        .current_attempt (current_attempt),
        .submission_result (submission_result)
    );

    and and1 (update_game_state, valid_submit, attempt_based_update_game_state);

    wire [2:0] current_attempt;
    attempts_remaining_led attempts_remaining_led0 (
        .current_attempt (current_attempt),
        .led_out (led_out)
    );

endmodule
