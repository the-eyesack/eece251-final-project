`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 09:01:53 PM
// Design Name: 
// Module Name: time_mux_static_messages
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


module time_mux_static_messages(
    input [6:0] pos0, pos1, pos2, pos3,
    input clk, rst,
    output wire [1:0] sel,
    output [6:0] sseg_out
    );

    wire clk_div;

    time_mux_clk_div clk_div0(
        .clk(clk),
        .rst(rst),
        .clk_div(clk_div)
    );

    counter_mod4 counter0 (
        .clk(clk_div),
        .Q(sel)
    );

    mux7bit_4to1 mux0 (
        .s (sel),
        .data_in ({pos3, pos2, pos1, pos0}),
        .D (sseg_out)
    );

endmodule
