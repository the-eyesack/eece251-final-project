`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 11:26:17 AM
// Design Name: 
// Module Name: main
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


module main(
    input clk, sw, rst,
    output [3:0] AN,
    output [6:0] sseg
    );

    wire sw_out;
    wire [15:0] gen;

    debouncer debouncer0 (
        .clk(clk),
        .PB(sw),
        .PB_up(sw_out)
    );

    lfsr lfsr0 (
        .clk(clk),
        .en(sw_out),
        .Q(gen)
    );

    wire [3:0] sseg_out;
    wire [1:0] AN_signal;

    time_mux time_mux0 (
        .a ({gen[0], gen[1], gen[2], gen[3]}),
        .b ({gen[4], gen[5], gen[6], gen[7]}),
        .c ({gen[8], gen[9], gen[10], gen[11]}),
        .d ({gen[12], gen[13], gen[14], gen[15]}),
        .clk(clk),
        .rst(rst),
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
