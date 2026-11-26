`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 06:02:47 PM
// Design Name: 
// Module Name: div_by_20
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


module div_by_20(
    input clk, rst,
    output wire clk_div
    );

    wire comp_output;

    div_by_10 decade_divider (
        .clk (clk),
        .rst (rst),
        .clk_div (comp_output)
    );

    // dff_en

    wire reset_wire;
    wire dff_input;
    wire not_Q;
    wire en_or_rst;

    not not1 (reset_wire, rst);
    not not2 (not_Q, clk_div);
    and and1 (dff_input, reset_wire, not_Q);
    or or1 (en_or_rst, comp_output, rst);

    dff_en dff_en0 (
        .in_D (dff_input),
        .in_CLK(clk),
        .data_out(clk_div),
        .in_EN(en_or_rst)
    );


endmodule
