`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 05:21:03 PM
// Design Name: 
// Module Name: dff_reset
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


module dff_reset(
    input in_D, in_CLK, reset,
    output data_out
    );

    wire reset_wire;
    wire dff_input;

    not not1 (reset_wire, reset);
    and and1 (dff_input, reset_wire, in_D);
    
    dff dff1 (
        .in_D (dff_input),
        .in_CLK (in_CLK),
        .data_out(data_out)
    );
    
endmodule