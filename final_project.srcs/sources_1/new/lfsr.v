`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 11:17:15 AM
// Design Name: 
// Module Name: lfsr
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


module lfsr(
    input clk, en,
    output [15:0] Q
    );
    
    wire feedback;

    wire d0_inv, q0_raw;
    xor xor0 (feedback, Q[15], Q[13], Q[12], Q[10]); 
    not not0 (d0_inv, feedback);
    not not1 (Q[0], q0_raw);

    wire d6_inv, q6_raw, d10_inv, q10_raw, d13_inv, q13_raw;
    not not2 (d6_inv, Q[5]);
    not not3 (Q[6], q6_raw);
    not not4 (d10_inv, Q[9]);
    not not5 (Q[10], q10_raw);
    not not6 (d13_inv, Q[12]);
    not not7 (Q[13], q13_raw);
    
    dff_en bit0  (.in_D(d0_inv), .in_CLK(clk), .in_EN(en), .data_out(q0_raw));
    dff_en bit1  (.in_D(Q[0]),   .in_CLK(clk), .in_EN(en), .data_out(Q[1]));
    dff_en bit2  (.in_D(Q[1]),   .in_CLK(clk), .in_EN(en), .data_out(Q[2]));
    dff_en bit3  (.in_D(Q[2]),   .in_CLK(clk), .in_EN(en), .data_out(Q[3]));
    dff_en bit4  (.in_D(Q[3]),   .in_CLK(clk), .in_EN(en), .data_out(Q[4]));
    dff_en bit5  (.in_D(Q[4]),   .in_CLK(clk), .in_EN(en), .data_out(Q[5]));
    dff_en bit6  (.in_D(d6_inv), .in_CLK(clk), .in_EN(en), .data_out(q6_raw));
    dff_en bit7  (.in_D(Q[6]),   .in_CLK(clk), .in_EN(en), .data_out(Q[7]));
    dff_en bit8  (.in_D(Q[7]),   .in_CLK(clk), .in_EN(en), .data_out(Q[8]));
    dff_en bit9  (.in_D(Q[8]),   .in_CLK(clk), .in_EN(en), .data_out(Q[9]));
    dff_en bit10 (.in_D(d10_inv),   .in_CLK(clk), .in_EN(en), .data_out(q10_raw));
    dff_en bit11 (.in_D(Q[10]),  .in_CLK(clk), .in_EN(en), .data_out(Q[11]));
    dff_en bit12 (.in_D(Q[11]),  .in_CLK(clk), .in_EN(en), .data_out(Q[12]));
    dff_en bit13 (.in_D(d13_inv),  .in_CLK(clk), .in_EN(en), .data_out(q13_raw));
    dff_en bit14 (.in_D(Q[13]),  .in_CLK(clk), .in_EN(en), .data_out(Q[14]));
    dff_en bit15 (.in_D(Q[14]),  .in_CLK(clk), .in_EN(en), .data_out(Q[15]));
endmodule
