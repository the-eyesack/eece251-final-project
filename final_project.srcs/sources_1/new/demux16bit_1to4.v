`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:41:10 PM
// Design Name: 
// Module Name: demux16bit_1to4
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


module demux16bit_1to4(
    input [15:0] data_in,
    input [1:0] s,
    output [15:0] D0, D1, D2, D3
    );

    wire not_s0, not_s1;
    not not0 (not_s0, s[0]);
    not not1 (not_s1, s[1]);

    wire [3:0] enable;
    and and0 (enable[0], not_s1, not_s0);
    and and1 (enable[1], not_s1, s[0]);
    and and2 (enable[2], s[1], not_s0);
    and and3 (enable[3], s[1], s[0]);

    // output line 0
    and out0_b0 (D0[0], data_in[0], enable[0]);
    and out0_b1 (D0[1], data_in[1], enable[0]);
    and out0_b2 (D0[2], data_in[2], enable[0]);
    and out0_b3 (D0[3], data_in[3], enable[0]);
    and out0_b4 (D0[4], data_in[4], enable[0]);
    and out0_b5 (D0[5], data_in[5], enable[0]);
    and out0_b6 (D0[6], data_in[6], enable[0]);
    and out0_b7 (D0[7], data_in[7], enable[0]);
    and out0_b8 (D0[8], data_in[8], enable[0]);
    and out0_b9 (D0[9], data_in[9], enable[0]);
    and out0_b10 (D0[10], data_in[10], enable[0]);
    and out0_b11 (D0[11], data_in[11], enable[0]);
    and out0_b12 (D0[12], data_in[12], enable[0]);
    and out0_b13 (D0[13], data_in[13], enable[0]);
    and out0_b14 (D0[14], data_in[14], enable[0]);
    and out0_b15 (D0[15], data_in[15], enable[0]);

    // output line 1
    and out1_b0 (D1[0], data_in[0], enable[1]);
    and out1_b1 (D1[1], data_in[1], enable[1]);
    and out1_b2 (D1[2], data_in[2], enable[1]);
    and out1_b3 (D1[3], data_in[3], enable[1]);
    and out1_b4 (D1[4], data_in[4], enable[1]);
    and out1_b5 (D1[5], data_in[5], enable[1]);
    and out1_b6 (D1[6], data_in[6], enable[1]);
    and out1_b7 (D1[7], data_in[7], enable[1]);
    and out1_b8 (D1[8], data_in[8], enable[1]);
    and out1_b9 (D1[9], data_in[9], enable[1]);
    and out1_b10 (D1[10], data_in[10], enable[1]);
    and out1_b11 (D1[11], data_in[11], enable[1]);
    and out1_b12 (D1[12], data_in[12], enable[1]);
    and out1_b13 (D1[13], data_in[13], enable[1]);
    and out1_b14 (D1[14], data_in[14], enable[1]);
    and out1_b15 (D1[15], data_in[15], enable[1]);

    // output line 2
    and out2_b0 (D2[0], data_in[0], enable[2]);
    and out2_b1 (D2[1], data_in[1], enable[2]);
    and out2_b2 (D2[2], data_in[2], enable[2]);
    and out2_b3 (D2[3], data_in[3], enable[2]);
    and out2_b4 (D2[4], data_in[4], enable[2]);
    and out2_b5 (D2[5], data_in[5], enable[2]);
    and out2_b6 (D2[6], data_in[6], enable[2]);
    and out2_b7 (D2[7], data_in[7], enable[2]);
    and out2_b8 (D2[8], data_in[8], enable[2]);
    and out2_b9 (D2[9], data_in[9], enable[2]);
    and out2_b10 (D2[10], data_in[10], enable[2]);
    and out2_b11 (D2[11], data_in[11], enable[2]);
    and out2_b12 (D2[12], data_in[12], enable[2]);
    and out2_b13 (D2[13], data_in[13], enable[2]);
    and out2_b14 (D2[14], data_in[14], enable[2]);
    and out2_b15 (D2[15], data_in[15], enable[2]);

    // output line 3
    and out3_b0 (D3[0], data_in[0], enable[3]);
    and out3_b1 (D3[1], data_in[1], enable[3]);
    and out3_b2 (D3[2], data_in[2], enable[3]);
    and out3_b3 (D3[3], data_in[3], enable[3]);
    and out3_b4 (D3[4], data_in[4], enable[3]);
    and out3_b5 (D3[5], data_in[5], enable[3]);
    and out3_b6 (D3[6], data_in[6], enable[3]);
    and out3_b7 (D3[7], data_in[7], enable[3]);
    and out3_b8 (D3[8], data_in[8], enable[3]);
    and out3_b9 (D3[9], data_in[9], enable[3]);
    and out3_b10 (D3[10], data_in[10], enable[3]);
    and out3_b11 (D3[11], data_in[11], enable[3]);
    and out3_b12 (D3[12], data_in[12], enable[3]);
    and out3_b13 (D3[13], data_in[13], enable[3]);
    and out3_b14 (D3[14], data_in[14], enable[3]);
    and out3_b15 (D3[15], data_in[15], enable[3]);
endmodule
