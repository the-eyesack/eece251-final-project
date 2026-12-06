`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 12:39:47 PM
// Design Name: 
// Module Name: stage1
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


module stage1(
    input clk, generate_val, M,
    output [3:0] AN,
    output [6:0] sseg
    );

    wire [15:0] gen;

   random_number_capture rand0 (
    .clk(clk),
    .get_value(generate_val),
    .rand_val (gen)
   );

    wire [3:0] sseg_out;
    wire [1:0] AN_signal;

    time_mux time_mux0 (
        .digit0 ({gen[0], gen[1], gen[2], gen[3]}),
        .digit1 ({gen[4], gen[5], gen[6], gen[7]}),
        .digit2 ({gen[8], gen[9], gen[10], gen[11]}),
        .digit3 ({gen[12], gen[13], gen[14], gen[15]}),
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
