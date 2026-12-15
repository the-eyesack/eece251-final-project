`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 04:19:00 PM
// Design Name: 
// Module Name: page_select
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: HANDLES STORAGE OF RECALL ANSWERS 
//  
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module page_select(
    input wire [15:0] sw,
    input clk, M, next_page_button, is_not_win_or_lose,
    input [1:0] max_page,
    output wire [63:0] recall_all_bits_out,
    output wire [15:0] selected_page_out,
    output wire [1:0] current_page
    );

    page_button_handler page_button_handler0 (
        //in
        .next_page_button(next_page_button),
        .max_page(max_page),
        .is_not_win_or_lose(is_not_win_or_lose),
        .clk (clk),
        .M(M),
        //out
        .current_page(current_page)
    );

    wire [15:0] page0, page1, page2, page3;

    wire not_ps0, not_ps1;
    not not0(not_ps0, current_page[0]);
    not not1(not_ps1, current_page[1]);

    wire page0_selected, page1_selected, page2_selected, page3_selected;
    and and0(page0_selected, not_ps1, not_ps0);
    and and1(page1_selected, not_ps1, current_page[0]);
    and and2(page2_selected, current_page[1], not_ps0);
    and and3(page3_selected, current_page[1], current_page[0]);

    // Page 0 Register
    dff_en page0_dff0  (.in_D(sw[0]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[0]));
    dff_en page0_dff1  (.in_D(sw[1]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[1]));
    dff_en page0_dff2  (.in_D(sw[2]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[2]));
    dff_en page0_dff3  (.in_D(sw[3]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[3]));
    dff_en page0_dff4  (.in_D(sw[4]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[4]));
    dff_en page0_dff5  (.in_D(sw[5]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[5]));
    dff_en page0_dff6  (.in_D(sw[6]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[6]));
    dff_en page0_dff7  (.in_D(sw[7]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[7]));
    dff_en page0_dff8  (.in_D(sw[8]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[8]));
    dff_en page0_dff9  (.in_D(sw[9]),  .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[9]));
    dff_en page0_dff10 (.in_D(sw[10]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[10]));
    dff_en page0_dff11 (.in_D(sw[11]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[11]));
    dff_en page0_dff12 (.in_D(sw[12]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[12]));
    dff_en page0_dff13 (.in_D(sw[13]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[13]));
    dff_en page0_dff14 (.in_D(sw[14]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[14]));
    dff_en page0_dff15 (.in_D(sw[15]), .in_CLK(clk), .in_EN(page0_selected), .data_out(page0[15]));

    // Page 1 Register
    dff_en page1_dff0  (.in_D(sw[0]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[0]));
    dff_en page1_dff1  (.in_D(sw[1]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[1]));
    dff_en page1_dff2  (.in_D(sw[2]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[2]));
    dff_en page1_dff3  (.in_D(sw[3]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[3]));
    dff_en page1_dff4  (.in_D(sw[4]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[4]));
    dff_en page1_dff5  (.in_D(sw[5]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[5]));
    dff_en page1_dff6  (.in_D(sw[6]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[6]));
    dff_en page1_dff7  (.in_D(sw[7]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[7]));
    dff_en page1_dff8  (.in_D(sw[8]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[8]));
    dff_en page1_dff9  (.in_D(sw[9]),  .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[9]));
    dff_en page1_dff10 (.in_D(sw[10]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[10]));
    dff_en page1_dff11 (.in_D(sw[11]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[11]));
    dff_en page1_dff12 (.in_D(sw[12]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[12]));
    dff_en page1_dff13 (.in_D(sw[13]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[13]));
    dff_en page1_dff14 (.in_D(sw[14]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[14]));
    dff_en page1_dff15 (.in_D(sw[15]), .in_CLK(clk), .in_EN(page1_selected), .data_out(page1[15]));

    // Page 2 
    dff_en page2_dff0  (.in_D(sw[0]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[0]));
    dff_en page2_dff1  (.in_D(sw[1]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[1]));
    dff_en page2_dff2  (.in_D(sw[2]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[2]));
    dff_en page2_dff3  (.in_D(sw[3]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[3]));
    dff_en page2_dff4  (.in_D(sw[4]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[4]));
    dff_en page2_dff5  (.in_D(sw[5]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[5]));
    dff_en page2_dff6  (.in_D(sw[6]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[6]));
    dff_en page2_dff7  (.in_D(sw[7]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[7]));
    dff_en page2_dff8  (.in_D(sw[8]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[8]));
    dff_en page2_dff9  (.in_D(sw[9]),  .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[9]));
    dff_en page2_dff10 (.in_D(sw[10]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[10]));
    dff_en page2_dff11 (.in_D(sw[11]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[11]));
    dff_en page2_dff12 (.in_D(sw[12]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[12]));
    dff_en page2_dff13 (.in_D(sw[13]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[13]));
    dff_en page2_dff14 (.in_D(sw[14]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[14]));
    dff_en page2_dff15 (.in_D(sw[15]), .in_CLK(clk), .in_EN(page2_selected), .data_out(page2[15]));

    // Page 3 
    dff_en page3_dff0  (.in_D(sw[0]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[0]));
    dff_en page3_dff1  (.in_D(sw[1]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[1]));
    dff_en page3_dff2  (.in_D(sw[2]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[2]));
    dff_en page3_dff3  (.in_D(sw[3]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[3]));
    dff_en page3_dff4  (.in_D(sw[4]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[4]));
    dff_en page3_dff5  (.in_D(sw[5]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[5]));
    dff_en page3_dff6  (.in_D(sw[6]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[6]));
    dff_en page3_dff7  (.in_D(sw[7]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[7]));
    dff_en page3_dff8  (.in_D(sw[8]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[8]));
    dff_en page3_dff9  (.in_D(sw[9]),  .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[9]));
    dff_en page3_dff10 (.in_D(sw[10]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[10]));
    dff_en page3_dff11 (.in_D(sw[11]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[11]));
    dff_en page3_dff12 (.in_D(sw[12]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[12]));
    dff_en page3_dff13 (.in_D(sw[13]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[13]));
    dff_en page3_dff14 (.in_D(sw[14]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[14]));
    dff_en page3_dff15 (.in_D(sw[15]), .in_CLK(clk), .in_EN(page3_selected), .data_out(page3[15]));

    mux16bit_4to1 mux0 (
        .data_in({page3, page2, page1, page0}),
        .s(current_page),
        .D(selected_page_out)
    );

    assign recall_all_bits_out = {page3, page2, page1, page0};
endmodule
