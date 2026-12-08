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

    wire generate_level_1, rst_or_gen_level1;
    // level1_reset level1_reset0 (
    //     .clk (clk),
    //     .rst (rst),
    //     .generate_level_1 (generate_level_1)
    // );
    // or or12932912 (rst_or_gen_level1, generate_level_1, rst);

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
        .rst (rst_or_gen_level1),
        .q (q),
        .p (max_pages),
        .M (M),
        .current_page (memorization_current_page)
    );

    // get and store random number
    wire get_random_value, u_delayed;
    
    dff u_delay_dff (
    .in_D(update_game_state),
    .in_CLK(clk),
    .data_out(u_delayed)
    );

    // wire init_delayed;
    // pulse_on_startup pulse_on_startup0(
    //     .clk(clk),
    //     .rst (rst_or_gen_level1),
    //     .init_delayed(init_delayed)
    // );


    // or  or2 (trigger_random, u_delayed, init_delayed);
    // or or3 (get_random_value, M, trigger_random);



    wire auto_running, auto_ready, auto_ready_prev, not_auto_ready_prev, init_pulse;

    auto_start auto_start0 (
        .clk(clk),
        .rst(rst),
        .running(auto_running),
        .ready(auto_ready)
    );

    // 1-cycle pulse when auto_ready transitions 0 -> 1
    dff ready_dff (.in_D(auto_ready), .in_CLK(clk), .data_out(auto_ready_prev));
    not not_rp (not_auto_ready_prev, auto_ready_prev);
    and and_ip (init_pulse, auto_ready, not_auto_ready_prev);

    wire u_delayed_M;
    and and0 (u_delayed_M, M, u_delayed);
    or  or2  (get_random_value, u_delayed_M, init_pulse);
    
    random_number_capture rand0 (
        .clk(clk),
        .get_value(get_random_value),
        .rand_val(generated_values)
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

    sseg_4digit_driver sseg_driver0 (
        .bit_value(sseg_bit_input[15:0]),
        .clk(clk),
        .sseg(sseg),
        .AN(AN)
    );

    memory_answer_full mem0 (
        .M(M),
        .rst(rst_or_gen_level1),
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
        .rst(rst_or_gen_level1),
        // out
        .update_game_state(recall_based_update_game_state),
        .submission_result(s),
        .led_out(attempts_left_led)
    );

endmodule
