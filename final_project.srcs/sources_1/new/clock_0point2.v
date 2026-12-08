`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:50:39 PM
// Design Name: 
// Module Name: clock_0point2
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

// 0.2Hz clock (5 second period)
module clock_0point2(
    input clk, rst,
    output clk_signal
    );

    wire div0_to_div1, div1_to_div2, div2_to_div3, div3_to_div4, div4_to_div5, di5_to_div6, div6_to_div7, div7_to_div8;
    div_by_20 div0 (
        .clk (clk),
        .rst (rst),
        .clk_div (div0_to_div1)
    );
    div_by_20 div1 (
        .clk (div0_to_div1),
        .rst (rst),
        .clk_div (div1_to_div2)
    );
    div_by_20 div2 (
        .clk (div1_to_div2),
        .rst (rst),
        .clk_div (div2_to_div3)
    );

    div_by_10 div3 (
        .clk (div2_to_div3),
        .rst (rst),
        .clk_div (div3_to_div4)    
    );
    div_by_10 div4 (
        .clk (div3_to_div4),
        .rst (rst),
        .clk_div (div4_to_div5)    
    );

    div_by_5 div5 (
        .clk (div4_to_div5),
        .rst (rst),
        .clk_div (div5_to_div6)   
    );
    div_by_5 div6 (
        .clk (div5_to_div6),
        .rst (rst),
        .clk_div (div6_to_div7)   
    );
    div_by_5 div7 (
        .clk (div6_to_div7),
        .rst (rst),
        .clk_div (div7_to_div8)   
    );
    div_by_5 div8 (
        .clk (div7_to_div8),
        .rst (rst),
        .clk_div (clk_signal)   
    );
    
endmodule
