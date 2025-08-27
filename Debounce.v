`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2025 00:31:47
// Design Name: 
// Module Name: Debounce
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


module Debounce #(
    parameter integer COUNT_MAX = 100_000  // ~1 ms at 100 MHz
)(
    input  wire clk,
    input  wire btn_in,
    output reg  btn_out = 1'b0
);

    // Width large enough to count up to COUNT_MAX
    localparam integer CNT_W = $clog2(COUNT_MAX + 1);

    reg [CNT_W-1:0] count  = {CNT_W{1'b0}};
    reg             stable = 1'b0;

    always @(posedge clk) begin
        if (btn_in != stable) begin
            stable <= btn_in;
            count  <= {CNT_W{1'b0}};
        end else if (count < COUNT_MAX) begin
            count <= count + 1'b1;
        end else begin
            btn_out <= stable;
        end
    end

endmodule
