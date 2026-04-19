`timescale 1ns / 1ps

module vending_machine_tb;

// Inputs
reg clk;
reg rst;
reg coin_5;
reg coin_10;

// Outputs
wire dispense;
wire [1:0] state;

// Instantiate the DUT (Device Under Test)
vending_machine uut (
    .clk(clk),
    .rst(rst),
    .coin_5(coin_5),
    .coin_10(coin_10),
    .dispense(dispense),
    .state(state)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    // Initialize
    clk = 0;
    rst = 1;
    coin_5 = 0;
    coin_10 = 0;

    // Reset
    #10 rst = 0;

    // Test Case 1: 5 + 5 + 5 = dispense
    #10 coin_5 = 1; #10 coin_5 = 0;
    #10 coin_5 = 1; #10 coin_5 = 0;
    #10 coin_5 = 1; #10 coin_5 = 0;

    // Test Case 2: 10 + 5 = dispense
    #10 coin_10 = 1; #10 coin_10 = 0;
    #10 coin_5 = 1; #10 coin_5 = 0;

    // Test Case 3: 10 + 10 = dispense
    #10 coin_10 = 1; #10 coin_10 = 0;
    #10 coin_10 = 1; #10 coin_10 = 0;

    // Finish simulation
    #50 $finish;
end

endmodule