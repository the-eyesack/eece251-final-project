`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 09:10:28 PM
// Design Name: 
// Module Name: sseg_controller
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


module sseg_controller(
    input win_signal, lose_signal, start_signal, clk,
    input [6:0] default_sseg,
    input [3:0] default_AN,
    output [3:0] controlled_AN,
    output [6:0] controlled_sseg //what actually is displayed
    );

    wire [6:0] win_sseg, lose_sseg, start_sseg;
    wire [3:0] win_AN, lose_AN, start_AN;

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

    wire [6:0] muxa_to_muxb;
    wire win_or_lose_signal;
    or or0 (win_or_lose_signal, win_signal, lose_signal);

    mux7bit_2to1 mux_a (
        .s (lose_signal),
        .data_in ({lose_sseg, win_sseg}),
        .D (muxa_to_muxb)
    );

    mux7bit_4to1 mux_b (
        .s ({win_or_lose_signal, start_signal}),
        .data_in ({muxa_to_muxb, muxa_to_muxb, start_sseg, default_sseg}),
        .D (controlled_sseg)
    );

    // AN mux
    wire [3:0] an_muxa_to_an_mux_b;
    mux4bit_2to1 AN_mux_a(
        .s (lose_signal),
        .data_in ({lose_AN, win_AN}),
        .D(an_muxa_to_an_mux_b)
    );

    mux4bit_4to1 AN_mux_b (
        .data_in ({an_muxa_to_an_mux_b, an_muxa_to_an_mux_b, start_AN, default_AN}),
        .s ({win_or_lose_signal, start_signal}),
        .D (controlled_AN)
    );
endmodule