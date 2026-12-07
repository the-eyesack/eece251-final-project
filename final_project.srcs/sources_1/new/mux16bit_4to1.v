`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:23:25 PM
// Design Name: 
// Module Name: mux16bit_4to1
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


module mux16bit_4to1(
    input  wire [1:0]  s,
    input  wire [63:0] data_in,
    output wire [15:0] D
);

    mux #(4,1) mux_bit0  (.data_out(D[0]),  .select_in(s), .data_in({data_in[48], data_in[32], data_in[16], data_in[0]}));
    mux #(4,1) mux_bit1  (.data_out(D[1]),  .select_in(s), .data_in({data_in[49], data_in[33], data_in[17], data_in[1]}));
    mux #(4,1) mux_bit2  (.data_out(D[2]),  .select_in(s), .data_in({data_in[50], data_in[34], data_in[18], data_in[2]}));
    mux #(4,1) mux_bit3  (.data_out(D[3]),  .select_in(s), .data_in({data_in[51], data_in[35], data_in[19], data_in[3]}));
    mux #(4,1) mux_bit4  (.data_out(D[4]),  .select_in(s), .data_in({data_in[52], data_in[36], data_in[20], data_in[4]}));
    mux #(4,1) mux_bit5  (.data_out(D[5]),  .select_in(s), .data_in({data_in[53], data_in[37], data_in[21], data_in[5]}));
    mux #(4,1) mux_bit6  (.data_out(D[6]),  .select_in(s), .data_in({data_in[54], data_in[38], data_in[22], data_in[6]}));
    mux #(4,1) mux_bit7  (.data_out(D[7]),  .select_in(s), .data_in({data_in[55], data_in[39], data_in[23], data_in[7]}));
    mux #(4,1) mux_bit8  (.data_out(D[8]),  .select_in(s), .data_in({data_in[56], data_in[40], data_in[24], data_in[8]}));
    mux #(4,1) mux_bit9  (.data_out(D[9]),  .select_in(s), .data_in({data_in[57], data_in[41], data_in[25], data_in[9]}));
    mux #(4,1) mux_bit10 (.data_out(D[10]), .select_in(s), .data_in({data_in[58], data_in[42], data_in[26], data_in[10]}));
    mux #(4,1) mux_bit11 (.data_out(D[11]), .select_in(s), .data_in({data_in[59], data_in[43], data_in[27], data_in[11]}));
    mux #(4,1) mux_bit12 (.data_out(D[12]), .select_in(s), .data_in({data_in[60], data_in[44], data_in[28], data_in[12]}));
    mux #(4,1) mux_bit13 (.data_out(D[13]), .select_in(s), .data_in({data_in[61], data_in[45], data_in[29], data_in[13]}));
    mux #(4,1) mux_bit14 (.data_out(D[14]), .select_in(s), .data_in({data_in[62], data_in[46], data_in[30], data_in[14]}));
    mux #(4,1) mux_bit15 (.data_out(D[15]), .select_in(s), .data_in({data_in[63], data_in[47], data_in[31], data_in[15]}));

endmodule