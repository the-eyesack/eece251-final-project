`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 11:41:14 AM
// Design Name: 
// Module Name: attempts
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


module attempts(
    input M, a, rst,
    output wire [3:0] d,
    output s, u
    );

    wire [3:0] q;
    
    wire not_a;
    not not2(not_a, a);
    
    wire not_M;
    not not0(not_M, M);
    
    wire inv_rst; 
    not not3(inv_rst, rst);
    
    wire not_q2;
    not not1(not_q2, q[2]);

    wire not_q0;
    not not4(not_q0, q[0]);

    // d2
    and and0(d[2], not_M, a, inv_rst);

    // d1
    wire q1_xor_q0;
    xor xor0(q1_xor_q0, q[1], q[0]);

    and and1(d[1], not_M, not_q2, q1_xor_q0, not_a, inv_rst);

    // d0
    and and2(d[0], not_M, not_q2, not_q0, not_a, inv_rst);

    // s
    and and3(s, not_M, a, inv_rst);

    // u
    wire a_or_q1;
    or or0(a_or_q1, a, q[1]);

    and and4(u, not_M, a_or_q1, inv_rst);
endmodule
