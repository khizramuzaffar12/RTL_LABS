// Lab 2-6 Testbench: for loop Pattern Detector '010'
`timescale 1ns/1ps

module tb_pattern_detector;
    reg  [31:0] din;
    wire [3:0]  count;

    pattern_detector uut (.din(din), .count(count));

    initial begin
        $dumpfile("lab2_6_pattern.vcd");
        $dumpvars(0, tb_pattern_detector);

        $display("          din (binary)           | count");
        $display("---------------------------------|------");

        din = 32'b0;  #10;
        $display("%032b |  %2d", din, count);

        // Single '010'
        din = 32'b010;  #10;
        $display("%032b |  %2d  (expect 1)", din, count);

        // Overlapping '01010' => 2
        din = 32'b01010; #10;
        $display("%032b |  %2d  (expect 2)", din, count);

        // '010010' => 2
        din = 32'b010010; #10;
        $display("%032b |  %2d  (expect 2)", din, count);

        // No pattern
        din = 32'hAAAAAAAA; #10;  // 10101010...
        $display("%032b |  %2d", din, count);

        // All zeros - no pattern
        din = 32'hFFFFFFFF; #10;
        $display("%032b |  %2d", din, count);

        din = 32'b01001001001001001001001001001010; #10;
        $display("%032b |  %2d", din, count);

        $display("Simulation complete.");
        $finish;
    end
endmodule
