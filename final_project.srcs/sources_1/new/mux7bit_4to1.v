`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 09:16:39 PM
// Design Name: 
// Module Name: mux7bit_4to1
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


module mux7bit_4to1(
    input  wire [1:0]  s,
    input  wire [27:0] data_in,
    output wire [6:0] D
);

    mux #(4,1) mux_bit0  (.data_out(D[0]),  .select_in(s), .data_in({data_in[21], data_in[14], data_in[7], data_in[0]}));
    mux #(4,1) mux_bit1  (.data_out(D[1]),  .select_in(s), .data_in({data_in[22], data_in[15], data_in[8], data_in[1]}));
    mux #(4,1) mux_bit2  (.data_out(D[2]),  .select_in(s), .data_in({data_in[23], data_in[16], data_in[9], data_in[2]}));
    mux #(4,1) mux_bit3  (.data_out(D[3]),  .select_in(s), .data_in({data_in[24], data_in[17], data_in[10], data_in[3]}));
    mux #(4,1) mux_bit4  (.data_out(D[4]),  .select_in(s), .data_in({data_in[25], data_in[18], data_in[11], data_in[4]}));
    mux #(4,1) mux_bit5  (.data_out(D[5]),  .select_in(s), .data_in({data_in[26], data_in[19], data_in[12], data_in[5]}));
    mux #(4,1) mux_bit6  (.data_out(D[6]),  .select_in(s), .data_in({data_in[27], data_in[20], data_in[13], data_in[6]}));

endmodule
