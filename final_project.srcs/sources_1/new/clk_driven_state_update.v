`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:56:54 PM
// Design Name: 
// Module Name: clk_driven_state_update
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


module clk_driven_state_update(
    input clk, M,
    output update_game_state
    );

    wire not_M;
    not not0 (not_M, M);


    wire clk_signal;
    clock_0point2 clock(
        .clk(clk),
        .rst(not_M),
        .clk_signal(clk_signal)
    );

    // rising edge detector
    wire clk_signal_delayed, not_clk_signal_delayed, rising_edge;
    dff edge_dff (
        .in_D(clk_signal),
        .in_CLK(clk),
        .data_out(clk_signal_delayed)
    );
    not not1 (not_clk_signal_delayed, clk_signal_delayed);
    and and0 (rising_edge, clk_signal, not_clk_signal_delayed);

    and and1 (update_game_state, rising_edge, M);
endmodule
