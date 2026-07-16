// Lab 2-6 Testbench: 8-bit Shifter
`timescale 1ns/1ps

module tb_shifter_8bit;
    reg        clk, load, shl, shr;
    reg  [7:0] din;
    wire [7:0] dout;

    shifter_8bit uut (.clk(clk), .load(load), .shl(shl),
                      .shr(shr), .din(din), .dout(dout));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("lab2_6_shifter.vcd");
        $dumpvars(0, tb_shifter_8bit);

        $display("Time | load shl shr | din | dout   | Operation");
        $display("-----|-------------|-----|--------|----------");

        // Load 0b00001010 = 10
        load=1; shl=0; shr=0; din=8'b00001010;
        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  | %8b | %8b | Load", $time, load, shl, shr, din, dout);

        // Shift left
        load=0; shl=1; shr=0;
        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  |   -     | %8b | SHL", $time, load, shl, shr, dout);

        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  |   -     | %8b | SHL", $time, load, shl, shr, dout);

        // Shift right
        load=0; shl=0; shr=1;
        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  |   -     | %8b | SHR", $time, load, shl, shr, dout);

        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  |   -     | %8b | SHR", $time, load, shl, shr, dout);

        // Hold
        load=0; shl=0; shr=0;
        @(posedge clk); #1;
        $display("%4t |  %b    %b   %b  |   -     | %8b | Hold", $time, load, shl, shr, dout);

        $display("Simulation complete.");
        $finish;
    end
endmodule
