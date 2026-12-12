`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 08:48:46 PM
// Design Name: 
// Module Name: sseg_start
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


module sseg_start(
    input clk,
    output [6:0] sseg_output,
    output [3:0] AN
    );


    wire [6:0] pos0, pos1, pos2, pos3, sseg_raw;
    assign pos3 = 7'b0011000; // P
    assign pos2 = 7'b1110001; // L 
    assign pos1 = 7'b0001000; // A
    assign pos0 = 7'b1000100; // Y

    time_mux_static_messages mux0 (
        .pos0 (pos0),
        .pos1 (pos1),
        .pos2 (pos2),
        .pos3 (pos3), 
        .clk(clk),
        // outputs
        .sel(AN_signal),
        .sseg_out(sseg_raw)
    );

    assign sseg_output = {sseg_raw[0], sseg_raw[1], sseg_raw[2], sseg_raw[3], sseg_raw[4], sseg_raw[5], sseg_raw[6]};

    // converts 2 bit into 4 bit AN
    wire [1:0] AN_signal;
    set_AN set_AN0 (
        .Q(AN_signal),
        .AN(AN)
    );

endmodule
