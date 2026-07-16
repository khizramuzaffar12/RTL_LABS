`timescale 1ns/1ps

module tb_divider_by3;

    reg         clk;
    reg         reset_n;
    reg  [15:0] din;
    wire [14:0] result;
    wire [1:0]  remainder;

    divider_by3 uut (
        .clk(clk),
        .reset_n(reset_n),
        .din(din),
        .result(result),
        .remainder(remainder)
    );

    // Clock generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("lab2_5_divider.vcd");
        $dumpvars(0, tb_divider_by3);

        $display(" din | quotient | remainder");
        $display("-----|----------|----------");

        // Test 1 : 0 / 3
        din = 16'd0;
        reset_n = 0;
        #12;
        reset_n = 1;
        #20;
        $display("%5d | %8d | %1d", din, result, remainder);

        // Test 2 : 3 / 3
        din = 16'd3;
        reset_n = 0;
        #12;
        reset_n = 1;
        #40;
        $display("%5d | %8d | %1d", din, result, remainder);

        // Test 3 : 10 / 3
        din = 16'd10;
        reset_n = 0;
        #12;
        reset_n = 1;
        #80;
        $display("%5d | %8d | %1d", din, result, remainder);

        // Test 4 : 99 / 3
        din = 16'd99;
        reset_n = 0;
        #12;
        reset_n = 1;
        #400;
        $display("%5d | %8d | %1d", din, result, remainder);

        // Test 5 : 100 / 3
        din = 16'd100;
        reset_n = 0;
        #12;
        reset_n = 1;
        #400;
        $display("%5d | %8d | %1d", din, result, remainder);

        $finish;
    end

endmodule
