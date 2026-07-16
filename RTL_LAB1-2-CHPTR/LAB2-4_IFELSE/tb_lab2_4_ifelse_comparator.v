// Lab 2-4 Testbench: 8-bit Comparator
`timescale 1ns/1ps

module tb_comparator_8bit;
    reg  [7:0] a, b;
    wire       greater, less, equal;

    comparator_8bit uut (.a(a), .b(b),
                         .greater(greater), .less(less), .equal(equal));

    initial begin
        $dumpfile("lab2_4_comparator.vcd");
        $dumpvars(0, tb_comparator_8bit);

        $display("  a   |   b   | greater | less | equal");
        $display("------|-------|---------|------|------");

        a = 8'd50;  b = 8'd30;  #10;
        $display(" %3d  |  %3d  |    %b    |   %b  |   %b", a, b, greater, less, equal);

        a = 8'd20;  b = 8'd80;  #10;
        $display(" %3d  |  %3d  |    %b    |   %b  |   %b", a, b, greater, less, equal);

        a = 8'd100; b = 8'd100; #10;
        $display(" %3d  |  %3d  |    %b    |   %b  |   %b", a, b, greater, less, equal);

        a = 8'd0;   b = 8'd255; #10;
        $display(" %3d  |  %3d  |    %b    |   %b  |   %b", a, b, greater, less, equal);

        a = 8'd255; b = 8'd0;   #10;
        $display(" %3d  |  %3d  |    %b    |   %b  |   %b", a, b, greater, less, equal);

        $display("Simulation complete.");
        $finish;
    end
endmodule
