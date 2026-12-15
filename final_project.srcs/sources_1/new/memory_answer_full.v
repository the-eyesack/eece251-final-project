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
// Description: saves the generated values 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module memory_answer_full(
    input M, clk, rst,
    input [1:0] current_page, //current_page is for the page being accessed
    input [15:0] input_bit,
    output [63:0] stored_bit
    );

    
    wire [1:0] inv_current_page;
    not not0(inv_current_page[0], current_page[0]);
    not not1(inv_current_page[1], current_page[1]);

    wire [3:0] enable, en_or_reset;
    // enable page 0-3 storage (translate 2 bit current_page to 1 bit enable)
    and and0 (enable[0], M, inv_current_page[1], inv_current_page[0]);
    and and1 (enable[1], M, inv_current_page[1], current_page[0]);
    and and2 (enable[2], M, current_page[1], inv_current_page[0]);
    and and3 (enable[3], M, current_page[1], current_page[0]);
    or or0 (en_or_reset[0], rst, enable[0]);
    or or1 (en_or_reset[1], rst, enable[1]);
    or or2 (en_or_reset[2], rst, enable[2]);
    or or3 (en_or_reset[3], rst, enable[3]);
    
    // page 0
    memory_1digit page0digit0 (
        .enable(en_or_reset[0]),
        .clk(clk),
        .rst(rst),
        .input_bit(input_bit[3:0]),
        .stored_bit(stored_bit[3:0])
    );

    memory_1digit page0digit1 (
        .enable(en_or_reset[0]),
        .clk(clk),
        .rst(rst),
        .input_bit(input_bit[7:4]),
        .stored_bit(stored_bit[7:4])
    );

    memory_1digit page0digit2 (
        .enable(en_or_reset[0]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[11:8]),
        .stored_bit(stored_bit[11:8])
    );

    memory_1digit page0digit3 (
        .enable(en_or_reset[0]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[15:12]),
        .stored_bit(stored_bit[15:12])
    );

    // Page 1
    memory_1digit page1digit0 (
        .enable(en_or_reset[1]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[3:0]),
        .stored_bit(stored_bit[19:16])
    );

    memory_1digit page1digit1 (
        .enable(en_or_reset[1]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[7:4]),
        .stored_bit(stored_bit[23:20])
    );

    memory_1digit page1digit2 (
        .enable(en_or_reset[1]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[11:8]),
        .stored_bit(stored_bit[27:24])
    );

    memory_1digit page1digit3 (
        .enable(en_or_reset[1]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[15:12]),
        .stored_bit(stored_bit[31:28])
    );

    // Page 2
    memory_1digit page2digit0 (
        .enable(en_or_reset[2]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[3:0]),
        .stored_bit(stored_bit[35:32])
    );

    memory_1digit page2digit1 (
        .enable(en_or_reset[2]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[7:4]),
        .stored_bit(stored_bit[39:36])
    );

    memory_1digit page2digit2 (
        .enable(en_or_reset[2]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[11:8]),
        .stored_bit(stored_bit[43:40])
    );

    memory_1digit page2digit3 (
        .enable(en_or_reset[2]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[15:12]),
        .stored_bit(stored_bit[47:44])
    );

    // Page 3
    memory_1digit page3digit0 (
        .enable (en_or_reset[3]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[3:0]),
        .stored_bit(stored_bit[51:48])
    );

    memory_1digit page3digit1 (
        .enable (en_or_reset[3]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[7:4]),
        .stored_bit(stored_bit[55:52])
    );

    memory_1digit page3digit2 (
        .enable (en_or_reset[3]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[11:8]),
        .stored_bit(stored_bit[59:56])
    );

    memory_1digit page3digit3 (
        .enable (en_or_reset[3]),
        .rst(rst),
        .clk(clk),
        .input_bit(input_bit[15:12]),
        .stored_bit(stored_bit[63:60])
    );

endmodule
