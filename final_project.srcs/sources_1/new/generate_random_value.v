`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 08:38:58 PM
// Design Name: 
// Module Name: generate_random_value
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


module generate_random_value(
    input update_game_state, clk, M,
    output [15:0] generated_values
    );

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
endmodule
