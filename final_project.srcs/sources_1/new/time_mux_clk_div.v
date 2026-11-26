`timescale 1ns / 1ps

module time_mux_clk_div(
    input  wire clk,
    input  wire rst,
    output wire clk_div
);

    wire div01, div12, div23, div34, div45;

    div_by_20 div20_0 (
        .clk(clk),
        .rst(rst),
        .clk_div(div01)
    );

    div_by_20 div20_1 (
        .clk(div01),
        .rst(rst),
        .clk_div(div12)
    );

    div_by_20 div20_2 (
        .clk(div12),
        .rst(rst),
        .clk_div(div23)
    );

    div_by_2 div2_0 (
        .clk(div23),
        .Q(div34)
    );

    div_by_2 div2_1 (
        .clk(div34),
        .Q(div45)
    );

    div_by_2 div2_2 (
        .clk(div45),
        .Q(clk_div)
    );

endmodule