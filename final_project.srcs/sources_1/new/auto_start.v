`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 
// Design Name: 
// Module Name: auto_start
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

module auto_start(
    input clk, rst,
    output running, ready
    );

    wire count0, count1, count2, count3, count4;
    wire next0, next1, next2, next3, next4;
    wire carry2, carry3, carry4;
    wire not_ready, not_rst, last_count;

    not not_ready0 (not_ready, ready);
    not not_rst0 (not_rst, rst);
    and and_running (running, not_ready, not_rst);

    not not_next0 (next0, count0);
    xor xor_next1 (next1, count1, count0);
    and and_carry2 (carry2, count0, count1);
    xor xor_next2 (next2, count2, carry2);
    and and_carry3 (carry3, carry2, count2);
    xor xor_next3 (next3, count3, carry3);
    and and_carry4 (carry4, carry3, count3);
    xor xor_next4 (next4, count4, carry4);

    wire count_en;
    wire [4:0] reset_D;
    wire ready_D;

    or or_count_en (count_en, running, rst);
    and and_reset0 (reset_D[0], next0, not_rst);
    and and_reset1 (reset_D[1], next1, not_rst);
    and and_reset2 (reset_D[2], next2, not_rst);
    and and_reset3 (reset_D[3], next3, not_rst);
    and and_reset4 (reset_D[4], next4, not_rst);
    and and_ready_D (ready_D, last_count, not_rst);

    dff_en bit0 (
        .in_D(reset_D[0]),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(count0)
    );

    dff_en bit1 (
        .in_D(reset_D[1]),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(count1)
    );

    dff_en bit2 (
        .in_D(reset_D[2]),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(count2)
    );

    dff_en bit3 (
        .in_D(reset_D[3]),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(count3)
    );

    dff_en bit4 (
        .in_D(reset_D[4]),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(count4)
    );

    and and_last (last_count, count0, count1, count2, count3, count4);
    dff_en bit5 (
        .in_D(ready_D),
        .in_CLK(clk),
        .in_EN(count_en),
        .data_out(ready)
    );
endmodule
