// Lab 2-7 Testbench: Shift Operator
`timescale 1ns/1ps

module tb_shift_op;
    reg        clock;
    reg  [3:0] i, b1;
    wire [3:0] regA;

    shift_op uut (.clock(clock), .i(i), .b1(b1), .regA(regA));

    initial clock = 0;
    always #5 clock = ~clock;

    initial begin
        $dumpfile("lab2_7_shift_op.vcd");
        $dumpvars(0, tb_shift_op);

        $display("  i  | b1 | i*b1 | i*b1<<3 | regA (lower 4 bits)");
        $display("-----|----|----- |---------|--------------------");

        i=4'd1; b1=4'd1;
        @(posedge clock); #1;
        $display("  %2d  |  %2d |  %3d  |   %4d   |  %4b (%2d)", i, b1, i*b1, (i*b1)<<3, regA, regA);

        i=4'd2; b1=4'd1;
        @(posedge clock); #1;
        $display("  %2d  |  %2d |  %3d  |   %4d   |  %4b (%2d)", i, b1, i*b1, (i*b1)<<3, regA, regA);

        i=4'd1; b1=4'd2;
        @(posedge clock); #1;
        $display("  %2d  |  %2d |  %3d  |   %4d   |  %4b (%2d)", i, b1, i*b1, (i*b1)<<3, regA, regA);

        i=4'd3; b1=4'd3;
        @(posedge clock); #1;
        $display("  %2d  |  %2d |  %3d  |   %4d   |  %4b (%2d)", i, b1, i*b1, (i*b1)<<3, regA, regA);

        $display("Note: regA only captures lower 4 bits; upper bits lost due to truncation.");
        $display("Simulation complete.");
        $finish;
    end
endmodule
