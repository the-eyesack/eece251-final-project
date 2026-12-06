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
    input clk, sw, rst,
    output [3:0] AN,
    output [6:0] sseg
    );

    wire u, success, M;
    wire [15:0] gen;
    wire [3:0] q;

    debouncer debouncer0 (
        .clk(clk),
        .PB(sw),
        .PB_up(u)
    );

    assign success = 1'b1;

    game_state_register game0 (
        .s (success),
        .u (u), 
        .rst (rst),
        .q (q),
        .M (M)
    );

    wire get_random_value, u_delayed;
    
    dff u_delay_dff (
    .in_D(u),
    .in_CLK(clk),
    .data_out(u_delayed)
    );

    and and0(get_random_value, M, u_delayed);

    random_number_capture rand0 (
        .clk(clk),
        .get_value(get_random_value),
        .AN(AN),
        .sseg(sseg)
    );


endmodule
