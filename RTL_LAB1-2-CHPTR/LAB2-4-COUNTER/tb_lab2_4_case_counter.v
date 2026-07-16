// Lab 2-4 Testbench: 8-bit Counter with case
`timescale 1ns/1ps

module tb_counter_8bit;
    reg        clk;
    reg  [1:0] c;
    reg  [7:0] din;
    wire [7:0] dout;

    counter_8bit uut (.clk(clk), .c(c), .din(din), .dout(dout));

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("lab2_4_case_counter.vcd");
        $dumpvars(0, tb_counter_8bit);

        $display("Time | c  | din | dout | Operation");
        $display("-----|----|----|------|----------");

        // Load 50
        din = 8'd50; c = 2'b00; @(posedge clk); #1;
        $display("%4t | %b | %3d | %3d  | Load", $time, c, din, dout);

        // Increment
        c = 2'b10; @(posedge clk); #1;
        $display("%4t | %b |  -  | %3d  | Increment", $time, c, dout);

        c = 2'b10; @(posedge clk); #1;
        $display("%4t | %b |  -  | %3d  | Increment", $time, c, dout);

        // Decrement
        c = 2'b01; @(posedge clk); #1;
        $display("%4t | %b |  -  | %3d  | Decrement", $time, c, dout);

        // Load new value
        din = 8'd200; c = 2'b00; @(posedge clk); #1;
        $display("%4t | %b | %3d | %3d  | Load", $time, c, din, dout);

        // Reset
        c = 2'b11; @(posedge clk); #1;
        $display("%4t | %b |  -  | %3d  | Reset", $time, c, dout);

        $display("Simulation complete.");
        $finish;
    end
endmodule
