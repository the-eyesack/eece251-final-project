`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 12:26:32 PM
// Design Name: 
// Module Name: memory_answer_full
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


module memory_answer_full(
    input M, p, clk,
    input [63:0] b,
    output [63:0] Q
    );

memory_1digit page0digit0 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[3:0]),
        .Q(Q[3:0])
    );

    memory_1digit page0digit1 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[7:4]),
        .Q(Q[7:4])
    );

    memory_1digit page0digit2 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[11:8]),
        .Q(Q[11:8])
    );

    memory_1digit page0digit3 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[15:12]),
        .Q(Q[15:12])
    );

    // Page 1 (31:16)
    memory_1digit page1digit0 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[19:16]),
        .Q(Q[19:16])
    );

    memory_1digit page1digit1 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[23:20]),
        .Q(Q[23:20])
    );

    memory_1digit page1digit2 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[27:24]),
        .Q(Q[27:24])
    );

    memory_1digit page1digit3 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[31:28]),
        .Q(Q[31:28])
    );

    // Page 2 (47:32)
    memory_1digit page2digit0 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[35:32]),
        .Q(Q[35:32])
    );

    memory_1digit page2digit1 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[39:36]),
        .Q(Q[39:36])
    );

    memory_1digit page2digit2 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[43:40]),
        .Q(Q[43:40])
    );

    memory_1digit page2digit3 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[47:44]),
        .Q(Q[47:44])
    );

    // Page 3 (63:48)
    memory_1digit page3digit0 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[51:48]),
        .Q(Q[51:48])
    );

    memory_1digit page3digit1 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[55:52]),
        .Q(Q[55:52])
    );

    memory_1digit page3digit2 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[59:56]),
        .Q(Q[59:56])
    );

    memory_1digit page3digit3 (
        .M(M),
        .p(p),
        .clk(clk),
        .b(b[63:60]),
        .Q(Q[63:60])
    );

endmodule
