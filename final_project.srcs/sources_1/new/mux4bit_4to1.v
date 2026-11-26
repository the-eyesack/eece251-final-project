`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 03:44:51 PM
// Design Name: 
// Module Name: mux8_5bit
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
module mux4bit_4to1(
    input  wire [1:0]  s,
    input  wire [15:0] data_in,
    output wire [3:0]  D
);

    mux #(4,1) mux_bit0 (
        .data_out(D[0]),
        .select_in(s),
        .data_in({data_in[12], data_in[8], data_in[4], data_in[0]})
    );

    mux #(4,1) mux_bit1 (
        .data_out(D[1]),
        .select_in(s),
        .data_in({data_in[13], data_in[9], data_in[5], data_in[1]})
    );

    mux #(4,1) mux_bit2 (
        .data_out(D[2]),
        .select_in(s),
        .data_in({data_in[14], data_in[10], data_in[6], data_in[2]})
    );

    mux #(4,1) mux_bit3 (
        .data_out(D[3]),
        .select_in(s),
        .data_in({data_in[15], data_in[11], data_in[7], data_in[3]})
    );

endmodule