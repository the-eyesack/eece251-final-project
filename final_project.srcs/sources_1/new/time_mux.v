`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 01:24:17 PM
// Design Name: 
// Module Name: time_mux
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


module time_mux(
    input [3:0] digit0, digit1, digit2, digit3,
    input clk, rst,
    output wire [1:0] sel,
    output [3:0] sseg_out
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

    mux4bit_4to1 mux0 (
        .s(sel),
        .data_in({digit3, digit2, digit1, digit0}),
        .D(sseg_out)
    );


endmodule
