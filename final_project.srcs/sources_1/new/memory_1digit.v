`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 12:22:00 PM
// Design Name: 
// Module Name: memory_1digit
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


module memory_1digit(
    input [3:0] b,
    input p, M, clk,
    output [3:0] Q
    );

    wire enable;
    and and0(enable, M, p);

    dff_en bit0(
        .in_D (b[0]),
        .in_EN (enable),
        .in_CLK (clk),
        .data_out(Q[0])
    );

    dff_en bit1(
        .in_D (b[1]),
        .in_EN (enable),
        .in_CLK (clk),
        .data_out(Q[1])
    );
    
    dff_en bit2(
        .in_D (b[2]),
        .in_EN (enable),
        .in_CLK (clk),
        .data_out(Q[2])
    );

    dff_en bit3(
        .in_D (b[3]),
        .in_EN (enable),
        .in_CLK (clk),
        .data_out(Q[3])
    );
endmodule
