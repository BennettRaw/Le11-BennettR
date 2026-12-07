`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/28/2023 01:35:20 PM
// Design Name: 
// Module Name: le9_tb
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

module test;
  reg en,clk,reset;
  reg [7:0] terminalcnt1, terminalcnt10;
  wire [7:0] cnt1, cnt2;
  wire pulse;
  wire pulse2;
  
  
  // Instantiate design under test
  state_cntr ones(
  .en(en), .clk(clk), .reset(reset), .pulse(pulse), .terminalcnt(terminalcnt1),.cnt(cnt1));
  state_cntr tens( .en(pulse), .clk(clk), .reset(reset), .pulse(pulse2), .terminalcnt(terminalcnt10),.cnt(cnt2));
  
  
    initial begin
    terminalcnt1 = 9; // initialise terminal count
    terminalcnt10 = 3; // intialise terminal count
    en = 0; // initial value
    clk = 0; //initialise clock
    reset = 0; // initialise reset
    #2
    reset = 1; //test reset
    #2 
    reset = 0; //test reset
    #6
    en = 1; //set enable to one
    #8000
    $finish;
    //$display("Value of c in hex is %h", c);
    //$display("Parity of c is %b", parity);
  end
  
  always begin
    #10
    clk = ~clk; // begins a 20ns period clock
  end
  
endmodule