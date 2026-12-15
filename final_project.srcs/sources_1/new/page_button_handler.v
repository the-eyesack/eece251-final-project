`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 05:06:38 PM
// Design Name: 
// Module Name: page_button_handler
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


module page_button_handler(
    input next_page_button, clk, M, is_not_win_or_lose, rst,
    input [1:0] max_page,
    output wire [1:0] current_page
    );

    wire btn_debounced, M_or_rst, not_M_or_rst;

    debouncer page_debouncer (
        .clk(clk),
        .PB(next_page_button),
        .PB_up(btn_debounced)
    );



    wire [1:0] next_page;

    wire inv_current_page_0, inv_current_page_1;
    not not0(inv_current_page_0, current_page[0]);
    not not1(inv_current_page_1, current_page[1]);

    // d1 
    wire d1_left, d1_right;
    and and0(d1_left, max_page[1], inv_current_page_1, current_page[0]);
    and and1(d1_right, max_page[1], max_page[0], current_page[1], inv_current_page_0);
    or or0 (next_page[1], d1_left, d1_right);

    // d0
    wire d0_left, d0_middle, d0_right;
    and and2(d0_left,  inv_current_page_1, inv_current_page_0, max_page[1]);
    and and3(d0_middle, inv_current_page_1, inv_current_page_0, max_page[0]);
    and and4(d0_right, inv_current_page_0, current_page[1], max_page[1], max_page[0]);
    or or1 (next_page[0], d0_left, d0_middle, d0_right);

    // M or rst resets current_page to 0
    or or_m_rst (M_or_rst, M, rst);
    not not2 (not_M_or_rst, M_or_rst);

    wire [1:0] ff_input;
    and and5 (ff_input[0], next_page[0], not_M_or_rst);
    and and6 (ff_input[1], next_page[1], not_M_or_rst);

    wire valid_next_page;
    
    and and7 (valid_next_page, btn_debounced, not_M_or_rst, is_not_win_or_lose);
    or or2 (ff_en, valid_next_page, M_or_rst);

    dff_en page_ff0 (
        .in_D(ff_input[0]),
        .in_CLK(clk),
        .in_EN(ff_en),
        .data_out(current_page[0])
    );

    dff_en page_ff1 (
        .in_D(ff_input[1]),
        .in_CLK(clk),
        .in_EN(ff_en),
        .data_out(current_page[1])
    );
endmodule
