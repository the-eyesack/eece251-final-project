`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 03:58:36 PM
// Design Name: 
// Module Name: sseg_driver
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


module sseg_driver(
    input [3:0] q,
    output CA,
    output CB,
    output CC,
    output CD,
    output CE,
    output CF,
    output CG,
    output AN3
    );

    wire X2_0, X2_1, X2_3, X2_4, X2_5, X2_6, X2_7, X2_8, X2_9, X2_10, X2_11, X2_13, X2_15, X2_16, X39_0, X39_2, X39_3, X39_5, X39_6, X39_8, X39_9, X39_11, X39_12, X39_13, X39_14, X39_16, X56, X93, X95, X101, X102, X105, X112, X113, X116, X164, X165, X166, X170, X183, X185, X186, X191, X193, X243, X245, X248, X257, X259, X260, X268, X271, X290, X299;

decoder #(4,1) CC (
.data_out( {X2_16,X2_15,1'bx,X2_13,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,X2_3,1'bx,1'bx} ),
.address_in( {q[3],q[2],q[1],q[0]} ),
.en_in( 1'b1)
);

or U11 (CC,X2_3, X2_13, X2_15, X2_16);

decoder #(4,1) CD (
.data_out( {X39_16,1'bx,1'bx,1'bx,1'bx,X39_11,1'bx,1'bx,X39_8,1'bx,1'bx,X39_5,1'bx,1'bx,X39_2,1'bx} ),
.address_in( {q[3],q[2],q[1],q[0]} ),
.en_in( 1'b1)
);

or U49 (CD,X39_2, X39_5, X39_8, X39_11, X39_16);

mux #(16,1) U56 (
.data_out(X56),
.select_in( {q[3],q[2],q[1],q[0]} ),
.data_in( {1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx} )
);


mux #(16,1) U2 (
	.data_out(CA),
	.select_in( {q[3],q[2],q[1],q[0]} ),
	.data_in( {1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0} )
);

mux #(16,1) U31 (
	.data_out(CB),
	.select_in( {q[3],q[2],q[1],q[0]} ),
	.data_in( {1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0} )
);

not U93 (X93,q[3]);

and U95 (X95,X93, q[0]);

not U101 (X101,q[2]);

not U102 (X102,q[1]);

and U105 (X105,X101, X102, q[0]);

not U112 (X112,q[3]);

not U113 (X113,q[1]);

and U116 (X116,X112, q[2], X113);

or U120 (CE,X116, X105, X95);

not U164 (X164,q[3]);

not U165 (X165,q[2]);

not U166 (X166,q[1]);

and U170 (X170,X164, X165, X166);

not U183 (X183,q[1]);

not U185 (X185,q[0]);

and U186 (X186,X183, X185, q[3], q[2]);

not U191 (X191,q[3]);

and U193 (X193,X191, q[2], q[1], q[0]);

or U198 (CG,X170, X186, X193);

not U243 (X243,q[3]);

not U245 (X245,q[2]);

and U248 (X248,X243, X245, q[0]);

not U257 (X257,q[3]);

not U259 (X259,q[2]);

and U260 (X260,q[1], X257, X259);

not U268 (X268,q[3]);

and U271 (X271,q[0], X268, q[1]);

and U290 (X290,q[2], q[0], X299, q[3]);

or U291 (CF,X248, X260, X271, X290);

not U299 (X299,q[1]);

endmodule

