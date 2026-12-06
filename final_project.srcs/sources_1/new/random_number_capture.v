`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 12:44:48 PM
// Design Name: 
// Module Name: random_number_capture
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


module random_number_capture(
    input clk, get_value,
    output [3:0] AN,
    output [6:0] sseg
    );
    
    wire [15:0] rand_val;
    wire [15:0] lfsr_raw;

    lfsr rng_core (
        .clk(clk),
        .en(1'b1),
        .Q(lfsr_raw)
    );

    dff_en cap0  (.in_D(lfsr_raw[0]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[0]));
    dff_en cap1  (.in_D(lfsr_raw[1]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[1]));
    dff_en cap2  (.in_D(lfsr_raw[2]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[2]));
    dff_en cap3  (.in_D(lfsr_raw[3]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[3]));
    dff_en cap4  (.in_D(lfsr_raw[4]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[4]));
    dff_en cap5  (.in_D(lfsr_raw[5]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[5]));
    dff_en cap6  (.in_D(lfsr_raw[6]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[6]));
    dff_en cap7  (.in_D(lfsr_raw[7]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[7]));
    dff_en cap8  (.in_D(lfsr_raw[8]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[8]));
    dff_en cap9  (.in_D(lfsr_raw[9]),  .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[9]));
    dff_en cap10 (.in_D(lfsr_raw[10]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[10]));
    dff_en cap11 (.in_D(lfsr_raw[11]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[11]));
    dff_en cap12 (.in_D(lfsr_raw[12]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[12]));
    dff_en cap13 (.in_D(lfsr_raw[13]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[13]));
    dff_en cap14 (.in_D(lfsr_raw[14]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[14]));
    dff_en cap15 (.in_D(lfsr_raw[15]), .in_CLK(clk), .in_EN(get_value), .data_out(rand_val[15]));


    wire [3:0] sseg_out;
    wire [1:0] AN_signal;

    time_mux time_mux0 (
        .digit0 ({rand_val[0], rand_val[1], rand_val[2], rand_val[3]}),
        .digit1 ({rand_val[4], rand_val[5], rand_val[6], rand_val[7]}),
        .digit2 ({rand_val[8], rand_val[9], rand_val[10], rand_val[11]}),
        .digit3 ({rand_val[12], rand_val[13], rand_val[14], rand_val[15]}),
        .clk(clk),
        .sel(AN_signal),
        .sseg_out(sseg_out)
    );

    set_AN set_AN0 (
        .Q(AN_signal),
        .AN(AN)
    );

    sseg_driver sseg_driver0(
        .q (sseg_out),
        .CA (sseg[0]),
        .CB (sseg[1]),
        .CC (sseg[2]),
        .CD (sseg[3]),
        .CE (sseg[4]),
        .CF (sseg[5]),
        .CG (sseg[6])
      );
endmodule
