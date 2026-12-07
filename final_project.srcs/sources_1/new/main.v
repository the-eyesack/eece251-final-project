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
    output wire s
    );

    wire u, M, submit_debounced;
    wire [15:0] generated_values;
    wire [1:0] max_pages;
    wire [63:0] saved_answer_values;


    debouncer debouncer0 (
        .clk(clk),
        .PB(next_state_tester),
        .PB_up(u)
    );

    debouncer debouncer1 (
        .clk(clk),
        .PB(submit_button),
        .PB_up(submit_debounced)
    );

    wire [1:0] memorization_current_page;

    wire update_game_state, submit_in_recall, not_M;
    not not1 (not_M, M);
    and and5 (submit_in_recall, submit_debounced, not_M);
    or or1 (update_game_state, u, submit_in_recall);

    game_state_register game0 (
        .s (s),
        .clk (clk),
        .u (update_game_state), 
        .rst (rst),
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

    and and0(get_random_value, M, u_delayed);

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
        .clk (clk),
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
        //out
        .recall_all_bits_out(recall_all_bits_out),
        .selected_page_out(recall_selected_page_out)
    );

    // chooses whether to display the generated values or the switch values
    wire [15:0] sseg_bit_input;
    
    wire is_lose, is_win, is_win_or_lose, M_or_lose, not_q0;
    and and1 (is_lose, q[3], q[2], q[1], q[0]);
    not not0 (not_q0, q[0]);
    and and2 (is_win, q[3], q[2], q[1], not_q0);

    or  or_sel0  (M_or_lose, M, is_lose);
    or or_sel1 (is_win_or_lose, is_win, is_lose);
    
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
        .rst(rst),
        .current_page(memorization_current_page),
        .clk(clk),
        .input_bit(generated_values),
        .stored_bit(saved_answer_values)
    );

    wire comparator_output;
    comparator_64bit comparator0 (
        .input_a(saved_answer_values),
        .input_b(recall_all_bits_out),
        .bit_comparison_out(comparator_output)
    );

    and and3 (s, comparator_output, submit_debounced);

endmodule
