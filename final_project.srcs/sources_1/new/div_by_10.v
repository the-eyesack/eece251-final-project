`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2026 07:00:10 PM
// Design Name: 
// Module Name: div_by_10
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


module div_by_10(
    input clk, rst,
    output wire clk_div
    );

    wire [3:0] counter_to_comp;
    wire [3:0] target_val;

    assign target_val = 4'b1001;
    
    decade_counter counter (
        .clk (clk),
        .reset (rst),
        .Q (counter_to_comp)
    );

    comparator comp (
        .a (counter_to_comp),
        .b (target_val),
        .F (clk_div)
    );

    

endmodule
