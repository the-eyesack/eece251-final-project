`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 01:33:34 PM
// Design Name: 
// Module Name: div_by_2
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


module div_by_2(
    input clk, reset,
    output wire Q
    );

    wire not_Q;
    not not0 (not_Q, Q);

    dff_reset dff0 (
        .in_D(not_Q),
        .in_CLK(clk),
        .reset(reset),
        .data_out(Q) 
    );

endmodule
