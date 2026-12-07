`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 06:49:48 PM
// Design Name: 
// Module Name: div_by_5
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


module div_by_5(
    input clk, rst,
    output wire clk_div
    );

    wire [2:0] counter_to_comp;
    wire [3:0] target_val;

    assign target_val = 4'b0100;
    
    mod_5_counter counter (
        .clk (clk),
        .reset (rst),
        .Q (counter_to_comp)
    );

    comparator comp (
        .a ({1'b0, counter_to_comp}),
        .b (target_val),
        .F (clk_div)
    );

endmodule