`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 11:26:17 AM
// Design Name: 
// Module Name: main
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


module main(
    input clk, rst, next_page_button, submit_button,
    input [15:0] sw,
    output [3:0] AN,
    output [6:0] sseg,
    output wire [3:0] q,
    output wire [1:0] current_page,
    output [2:0] attempts_left_led
    );

    wire update_game_state, recall_based_update_game_state, submission_result, M;
    wire [15:0] generated_values;
    wire [1:0] max_page;
    wire [63:0] saved_answer_values;

    // Game State (primary FSM)
    wire [1:0] memorization_current_page;
    wire start_signal;
    game_state_register game0 (
        .submission_result (submission_result),
        .clk (clk),
        .u (update_game_state), 
        .begin_button (submit_button),
        .rst (rst),
        .not_begun (start_signal),
        // output
        .q (q),
        .p (max_page),
        .M (M),
        .current_page (memorization_current_page)
    );

    // detects if game has been won, lost, or neither
    wire is_lose, is_win, is_not_win_or_lose;
    detect_win_lose winlose_detector (
        .game_state (q),
        .is_lose (is_lose),
        .is_win (is_win),
        .is_not_win_or_lose (is_not_win_or_lose)
    );
    
    // clock that drives game state
    wire clk_driven_update_game_state;
    clk_driven_state_update clk_driven_state_updater(
        .clk (clk),
        .M (M),
        .update_game_state(clk_driven_update_game_state)
    );
    or or1 (update_game_state, clk_driven_update_game_state, recall_based_update_game_state);


    // get and store random number during memorization
    generate_random_value generator(
        .update_game_state(update_game_state),
        .clk (clk),
        .M (M),
        .generated_values (generated_values)
    );

    memory_answer_full memorization_storage (
        .M(M),
        .rst(rst),
        .current_page(memorization_current_page),
        .clk(clk),
        .input_bit(generated_values),
        .stored_bit(saved_answer_values)   
    );
    
    // handle player submission during recall phase
    recall_submission_handler recall_submission_handler0 (
        .recall_all_bits_out(recall_all_bits_out),
        .saved_answer_values(saved_answer_values),
        .clk(clk),
        .submit_button(submit_button),
        .M(M),
        .is_not_win_or_lose(is_not_win_or_lose),
        .rst(rst),
        // out
        .update_game_state(recall_based_update_game_state),
        .submission_result(submission_result),
        .led_out(attempts_left_led)
    );

    // page selector logic
    wire [15:0] recall_selected_page_out;
    wire [63:0] recall_all_bits_out;
    
    page_select page_select0 (
        //in
        .next_page_button(next_page_button),
        .max_page(max_page),
        .is_not_win_or_lose(is_not_win_or_lose),
        .sw(sw),
        .rst (rst),
        .clk(clk),
        .M(M),
        //out
        .recall_all_bits_out(recall_all_bits_out),
        .current_page (current_page),
        .selected_page_out(recall_selected_page_out)
    );

    wire [6:0] default_sseg;
    wire [3:0] default_AN;
    // handles control of sseg during gameplay 
    sseg_4digit_driver sseg_default (
        .generated_values (generated_values),
        .recall_selected_page_out (recall_selected_page_out),
        .clk(clk),
        .M (M),
        .sseg_out(default_sseg),
        .AN(default_AN)
    );

    sseg_controller sseg_controller0 (
        .clk (clk),
        .default_sseg(default_sseg),
        .default_AN(default_AN),
        .win_signal(is_win),
        .lose_signal(is_lose),
        .start_signal(start_signal),
        // output
        .controlled_sseg(sseg),
        .controlled_AN(AN)      
    );

endmodule
