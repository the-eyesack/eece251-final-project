`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 09:26:05 PM
// Design Name: 
// Module Name: detect_win_lose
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


module detect_win_lose(
    input [3:0] game_state,
    output wire is_lose, is_win, is_not_win_or_lose
    );

    wire not_q0, is_win_or_lose;

    and and1 (is_lose, game_state[3], game_state[2], game_state[1], game_state[0]);
    not not0 (not_q0, game_state[0]);
    and and2 (is_win, game_state[3], game_state[2], game_state[1], not_q0);

    or or_sel1 (is_win_or_lose, is_win, is_lose);
    not not1 (is_not_win_or_lose, is_win_or_lose);
endmodule
