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
    input  wire [3:0] input_bit,
    input  wire       enable,
    input  wire       clk,
    input  wire       rst,
    output wire [3:0] stored_bit
    );

    wire not_rst, en_or_rst;
    wire [3:0] d_reset;

    not not0  (not_rst, rst);
    or  or_en (en_or_rst, enable, rst);

    and and0 (d_reset[0], not_rst, input_bit[0]);
    and and1 (d_reset[1], not_rst, input_bit[1]);
    and and2 (d_reset[2], not_rst, input_bit[2]);
    and and3 (d_reset[3], not_rst, input_bit[3]);

    dff_en bit0(
        .in_D     (d_reset[0]),
        .in_EN    (en_or_rst),
        .in_CLK   (clk),
        .data_out (stored_bit[0])
    );

    dff_en bit1(
        .in_D     (d_reset[1]),
        .in_EN    (en_or_rst),
        .in_CLK   (clk),
        .data_out (stored_bit[1])
    );
    
    dff_en bit2(
        .in_D     (d_reset[2]),
        .in_EN    (en_or_rst),
        .in_CLK   (clk),
        .data_out (stored_bit[2])
    );

    dff_en bit3(
        .in_D     (d_reset[3]),
        .in_EN    (en_or_rst),
        .in_CLK   (clk),
        .data_out (stored_bit[3])
    );

endmodule