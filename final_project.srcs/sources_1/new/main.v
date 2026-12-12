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
    input clk, next_state_tester, rst, next_page_button, submit_button,
    input [15:0] sw,
    output [3:0] AN,
    output [6:0] sseg,
    output wire [3:0] q,
    output wire [1:0] current_page,
    output [2:0] attempts_left_led
    );

    wire update_game_state, recall_based_update_game_state;
    wire s, M, button_based_update_game_state, clk_driven_update_game_state;
    wire [15:0] generated_values;
    wire [1:0] max_pages;
    wire [63:0] saved_answer_values;

    debouncer debouncer0 (
        .clk(clk),
        .PB(next_state_tester),
        .PB_up(button_based_update_game_state)
    );

    clk_driven_state_update clk_driven_state_updater(
        .clk (clk),
        .M (M),
        .update_game_state(clk_driven_update_game_state)
    );

    wire [1:0] memorization_current_page;

    or or1 (update_game_state, clk_driven_update_game_state, button_based_update_game_state, recall_based_update_game_state);

    game_state_register game0 (
        .s (s),
        .clk (clk),
        .u (update_game_state), 
        .begin_button (submit_button),
        .not_begun (start_signal),
        .rst (rst),
        .q (q),
        .p (max_pages),
        .M (M),
        .current_page (memorization_current_page)
    );

    // get and store random number

    wire get_random_value, u_delayed, M_prev, not_M_prev, new_m_state;

    dff u_delay_dff (
        .in_D     (update_game_state),
        .in_CLK   (clk),
        .data_out (u_delayed)
    );

    dff m_edge_dff (
        .in_D     (M),
        .in_CLK   (clk),
        .data_out (M_prev)
    );

    not not_mp      (not_M_prev, M_prev);
    or  or_new_m    (new_m_state, not_M_prev, u_delayed);
    and and0        (get_random_value, M, new_m_state);

    random_number_capture rand0 (
        .clk       (clk),
        .get_value (get_random_value),
        .rand_val  (generated_values)
    );
    
    // page selector logic

    page_button_handler page_button_handler0 (
        //in
        .next_page_button(next_page_button),
        .max_page(max_pages),
        .is_not_win_or_lose(is_not_win_or_lose),
        .clk (clk),
        .M(M),
        //out
        .current_page(current_page)
    );

    wire [15:0] recall_selected_page_out;
    wire [63:0] recall_all_bits_out;
    page_select page_select0 (
        //in
        .sw(sw),
        .clk(clk),
        .page_selected(current_page),
        .M(M),
        //out
        .recall_all_bits_out(recall_all_bits_out),
        .selected_page_out(recall_selected_page_out)
    );

    // chooses whether to display the generated values or the switch values
    wire [15:0] sseg_bit_input;
    
    wire is_lose, is_win, is_win_or_lose, M_or_lose, not_q0, is_not_win_or_lose;
    and and1 (is_lose, q[3], q[2], q[1], q[0]);
    not not0 (not_q0, q[0]);
    and and2 (is_win, q[3], q[2], q[1], not_q0);

    or  or_sel0  (M_or_lose, M, is_lose);
    or or_sel1 (is_win_or_lose, is_win, is_lose);
    not not1 (is_not_win_or_lose, is_win_or_lose);
    
    mux16bit_4to1 mux0 (
        .s({is_win_or_lose, M_or_lose}), // 00=recall, 01=memorize, 10=win, 11=lose
        .data_in({16'h0000, 16'hFFFF, generated_values, recall_selected_page_out}),
        .D(sseg_bit_input)
    );

    // sseg NOTE: might have to add invididual ANs
    wire [6:0] default_sseg, start_sseg, lose_sseg, win_sseg;
    wire [3:0] start_AN, default_AN, lose_AN, win_AN; //may or may not be used
    wire start_signal;

    sseg_start sseg_start0 (
        .clk(clk),
        .sseg_output (start_sseg),
        .AN (start_AN)
    );

    sseg_lose sseg_lose0 (
        .clk(clk),
        .sseg_output (lose_sseg),
        .AN (lose_AN)
    );

    sseg_win sseg_win0 (
        .clk(clk),
        .sseg_output (win_sseg),
        .AN (win_AN)
    );

    sseg_4digit_driver sseg_default (
        .bit_value(sseg_bit_input[15:0]),
        .clk(clk),
        .sseg(default_sseg),
        .AN(default_AN)
    );


    sseg_controller sseg_controller0 (
        .win_sseg(win_sseg),
        .lose_sseg(lose_sseg),
        .default_sseg(default_sseg),
        .start_sseg(start_sseg),  
        .win_AN(win_AN),
        .lose_AN(lose_AN),
        .default_AN(default_AN),
        .start_AN(start_AN), 
        .win_signal(is_win),
        .lose_signal(is_lose),
        .start_signal(start_signal),
        .controlled_sseg(sseg),
        .controlled_AN(AN)      
    );

    memory_answer_full mem0 (
        .M(M),
        .rst(rst),
        .current_page(memorization_current_page),
        .clk(clk),
        .input_bit(generated_values),
        .stored_bit(saved_answer_values)   
    );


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
        .submission_result(s),
        .led_out(attempts_left_led)
    );

endmodule
