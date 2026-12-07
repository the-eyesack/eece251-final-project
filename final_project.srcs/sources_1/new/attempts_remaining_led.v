`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 10:59:04 AM
// Design Name: 
// Module Name: attempts_remaining_led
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


module attempts_remaining_led(
    input [2:0] current_attempt,
    output [2:0] led_out
    );

    // to display current attempt instead of attempts remaining (debug)
    // assign led_out = current_attempt;

    wire [2:0] not_q;
    not not0(not_q[0], current_attempt[0]);
    not not1(not_q[1], current_attempt[1]);
    not not2(not_q[2], current_attempt[2]);

    // led_out[2]
    and and0(led_out[2], not_q[2], not_q[1], not_q[0]);
    
    // led_out[1]
    and and1(led_out[1], not_q[2], not_q[1]);
    
    // led_out[0]
    wire q1_and_q0;
    and and2 (q1_and_q0, current_attempt[1], current_attempt[0]);
    not not3 (led_out[0], q1_and_q0);
endmodule
