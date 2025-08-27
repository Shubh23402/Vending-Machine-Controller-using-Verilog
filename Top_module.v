`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.06.2025 21:22:30
// Design Name: 
// Module Name: Top_module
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


module Top_module(
input clk,
input btnU, //up button on basys 3
input btnC, //center button on basys 3
input btnR, //5 rupees - right button on basys 3
input btnL, //10 rupees - left button on basys 3
input [7:0] sw,
output [7:0] led,
output [6:0] seg,
output [3:0] an
);

wire [11:0] money;
wire deb_btnC, deb_btnR, deb_btnL;

Debounce dbnC(clk, btnC, deb_btnC); //buy
Debounce dbnR(clk, btnR, deb_btnR); //five rupee
Debounce dbnL(clk, btnL, deb_btnL); //ten rupee

wire [3:0] thos,huns,tens,ones;

Binary_to_BCD BCD(money,thos,huns,tens,ones);
Seven_seg SS(clk,deb_btnC,thos,huns,tens,ones,seg,an);

Vending_Machine VM(clk,btnU,deb_btnR,deb_btnL,sw[3:0],deb_btnC,sw[7:4],money,led[3:0],led[7:4]);

endmodule
