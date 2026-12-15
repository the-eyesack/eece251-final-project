`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 03:41:27 PM
// Design Name: 
// Module Name: sseg_4digit_driver
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: control of sseg during gameplay (default)
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sseg_4digit_driver(
    input [15:0] generated_values, recall_selected_page_out,
    input clk, M,
    output [6:0] sseg_out,
    output [3:0] AN
    );
    
    wire [15:0] bit_value;

    mux16bit_2to1 mux0 (
        .s(M), // 0 = recall, 1 = memorize
        .data_in({generated_values, recall_selected_page_out}),
        .D(bit_value)
    );

    wire [3:0] sseg_out_q;
    wire [1:0] AN_signal;

    time_mux time_mux0 (
        .digit0 ({bit_value[3], bit_value[2], bit_value[1], bit_value[0]}),
        .digit1 ({bit_value[7], bit_value[6], bit_value[5], bit_value[4]}),
        .digit2 ({bit_value[11], bit_value[10], bit_value[9], bit_value[8]}),
        .digit3 ({bit_value[15], bit_value[14], bit_value[13], bit_value[12]}),
        .clk(clk),
        .sel(AN_signal),
        .sseg_out(sseg_out_q)
    );

    set_AN set_AN0 (
        .Q(AN_signal),
        .AN(AN)
    );

    sseg_driver sseg_driver0(
        .q (sseg_out_q),
        .CA (sseg_out[0]),
        .CB (sseg_out[1]),
        .CC (sseg_out[2]),
        .CD (sseg_out[3]),
        .CE (sseg_out[4]),
        .CF (sseg_out[5]),
        .CG (sseg_out[6])
      );
endmodule
