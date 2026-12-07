`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 03:53:55 PM
// Design Name: 
// Module Name: mux64bit_2to1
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


module mux64bit_2to1(
    input wire sel,
    input wire [63:0] line1, line2,
    output wire [63:0] D
);

    mux #(2,1) mux_bit0  (.data_out(D[0]),  .select_in(sel), .data_in({line1[0],  line2[0]}));
    mux #(2,1) mux_bit1  (.data_out(D[1]),  .select_in(sel), .data_in({line1[1],  line2[1]}));
    mux #(2,1) mux_bit2  (.data_out(D[2]),  .select_in(sel), .data_in({line1[2],  line2[2]}));
    mux #(2,1) mux_bit3  (.data_out(D[3]),  .select_in(sel), .data_in({line1[3],  line2[3]}));
    mux #(2,1) mux_bit4  (.data_out(D[4]),  .select_in(sel), .data_in({line1[4],  line2[4]}));
    mux #(2,1) mux_bit5  (.data_out(D[5]),  .select_in(sel), .data_in({line1[5],  line2[5]}));
    mux #(2,1) mux_bit6  (.data_out(D[6]),  .select_in(sel), .data_in({line1[6],  line2[6]}));
    mux #(2,1) mux_bit7  (.data_out(D[7]),  .select_in(sel), .data_in({line1[7],  line2[7]}));
    mux #(2,1) mux_bit8  (.data_out(D[8]),  .select_in(sel), .data_in({line1[8],  line2[8]}));
    mux #(2,1) mux_bit9  (.data_out(D[9]),  .select_in(sel), .data_in({line1[9],  line2[9]}));
    mux #(2,1) mux_bit10 (.data_out(D[10]), .select_in(sel), .data_in({line1[10],  line2[10]}));
    mux #(2,1) mux_bit11 (.data_out(D[11]), .select_in(sel), .data_in({line1[11],  line2[11]}));
    mux #(2,1) mux_bit12 (.data_out(D[12]), .select_in(sel), .data_in({line1[12],  line2[12]}));
    mux #(2,1) mux_bit13 (.data_out(D[13]), .select_in(sel), .data_in({line1[13],  line2[13]}));
    mux #(2,1) mux_bit14 (.data_out(D[14]), .select_in(sel), .data_in({line1[14],  line2[14]}));
    mux #(2,1) mux_bit15 (.data_out(D[15]), .select_in(sel), .data_in({line1[15],  line2[15]}));
    mux #(2,1) mux_bit16 (.data_out(D[16]), .select_in(sel), .data_in({line1[16],  line2[16]}));
    mux #(2,1) mux_bit17 (.data_out(D[17]), .select_in(sel), .data_in({line1[17],  line2[17]}));
    mux #(2,1) mux_bit18 (.data_out(D[18]), .select_in(sel), .data_in({line1[18],  line2[18]}));
    mux #(2,1) mux_bit19 (.data_out(D[19]), .select_in(sel), .data_in({line1[19],  line2[19]}));
    mux #(2,1) mux_bit20 (.data_out(D[20]), .select_in(sel), .data_in({line1[20],  line2[20]}));
    mux #(2,1) mux_bit21 (.data_out(D[21]), .select_in(sel), .data_in({line1[21],  line2[21]}));
    mux #(2,1) mux_bit22 (.data_out(D[22]), .select_in(sel), .data_in({line1[22],  line2[22]}));
    mux #(2,1) mux_bit23 (.data_out(D[23]), .select_in(sel), .data_in({line1[23],  line2[23]}));
    mux #(2,1) mux_bit24 (.data_out(D[24]), .select_in(sel), .data_in({line1[24],  line2[24]}));
    mux #(2,1) mux_bit25 (.data_out(D[25]), .select_in(sel), .data_in({line1[25],  line2[25]}));
    mux #(2,1) mux_bit26 (.data_out(D[26]), .select_in(sel), .data_in({line1[26],  line2[26]}));
    mux #(2,1) mux_bit27 (.data_out(D[27]), .select_in(sel), .data_in({line1[27],  line2[27]}));
    mux #(2,1) mux_bit28 (.data_out(D[28]), .select_in(sel), .data_in({line1[28],  line2[28]}));
    mux #(2,1) mux_bit29 (.data_out(D[29]), .select_in(sel), .data_in({line1[29],  line2[29]}));
    mux #(2,1) mux_bit30 (.data_out(D[30]), .select_in(sel), .data_in({line1[30],  line2[30]}));
    mux #(2,1) mux_bit31 (.data_out(D[31]), .select_in(sel), .data_in({line1[31],  line2[31]}));
    mux #(2,1) mux_bit32 (.data_out(D[32]), .select_in(sel), .data_in({line1[32],  line2[32]}));
    mux #(2,1) mux_bit33 (.data_out(D[33]), .select_in(sel), .data_in({line1[33],  line2[33]}));
    mux #(2,1) mux_bit34 (.data_out(D[34]), .select_in(sel), .data_in({line1[34],  line2[34]}));
    mux #(2,1) mux_bit35 (.data_out(D[35]), .select_in(sel), .data_in({line1[35],  line2[35]}));
    mux #(2,1) mux_bit36 (.data_out(D[36]), .select_in(sel), .data_in({line1[36], line2[36]}));
    mux #(2,1) mux_bit37 (.data_out(D[37]), .select_in(sel), .data_in({line1[37], line2[37]}));
    mux #(2,1) mux_bit38 (.data_out(D[38]), .select_in(sel), .data_in({line1[38], line2[38]}));
    mux #(2,1) mux_bit39 (.data_out(D[39]), .select_in(sel), .data_in({line1[39], line2[39]}));
    mux #(2,1) mux_bit40 (.data_out(D[40]), .select_in(sel), .data_in({line1[40], line2[40]}));
    mux #(2,1) mux_bit41 (.data_out(D[41]), .select_in(sel), .data_in({line1[41], line2[41]}));
    mux #(2,1) mux_bit42 (.data_out(D[42]), .select_in(sel), .data_in({line1[42], line2[42]}));
    mux #(2,1) mux_bit43 (.data_out(D[43]), .select_in(sel), .data_in({line1[43], line2[43]}));
    mux #(2,1) mux_bit44 (.data_out(D[44]), .select_in(sel), .data_in({line1[44], line2[44]}));
    mux #(2,1) mux_bit45 (.data_out(D[45]), .select_in(sel), .data_in({line1[45], line2[45]}));
    mux #(2,1) mux_bit46 (.data_out(D[46]), .select_in(sel), .data_in({line1[46], line2[46]}));
    mux #(2,1) mux_bit47 (.data_out(D[47]), .select_in(sel), .data_in({line1[47], line2[47]}));
    mux #(2,1) mux_bit48 (.data_out(D[48]), .select_in(sel), .data_in({line1[48], line2[48]}));
    mux #(2,1) mux_bit49 (.data_out(D[49]), .select_in(sel), .data_in({line1[49], line2[49]}));
    mux #(2,1) mux_bit50 (.data_out(D[50]), .select_in(sel), .data_in({line1[50], line2[50]}));
    mux #(2,1) mux_bit51 (.data_out(D[51]), .select_in(sel), .data_in({line1[51], line2[51]}));
    mux #(2,1) mux_bit52 (.data_out(D[52]), .select_in(sel), .data_in({line1[52], line2[52]}));
    mux #(2,1) mux_bit53 (.data_out(D[53]), .select_in(sel), .data_in({line1[53], line2[53]}));
    mux #(2,1) mux_bit54 (.data_out(D[54]), .select_in(sel), .data_in({line1[54], line2[54]}));
    mux #(2,1) mux_bit55 (.data_out(D[55]), .select_in(sel), .data_in({line1[55], line2[55]}));
    mux #(2,1) mux_bit56 (.data_out(D[56]), .select_in(sel), .data_in({line1[56], line2[56]}));
    mux #(2,1) mux_bit57 (.data_out(D[57]), .select_in(sel), .data_in({line1[57], line2[57]}));
    mux #(2,1) mux_bit58 (.data_out(D[58]), .select_in(sel), .data_in({line1[58], line2[58]}));
    mux #(2,1) mux_bit59 (.data_out(D[59]), .select_in(sel), .data_in({line1[59], line2[59]}));
    mux #(2,1) mux_bit60 (.data_out(D[60]), .select_in(sel), .data_in({line1[60], line2[60]}));
    mux #(2,1) mux_bit61 (.data_out(D[61]), .select_in(sel), .data_in({line1[61], line2[61]}));
    mux #(2,1) mux_bit62 (.data_out(D[62]), .select_in(sel), .data_in({line1[62], line2[62]}));
    mux #(2,1) mux_bit63 (.data_out(D[63]), .select_in(sel), .data_in({line1[63], line2[63]}));

endmodule
