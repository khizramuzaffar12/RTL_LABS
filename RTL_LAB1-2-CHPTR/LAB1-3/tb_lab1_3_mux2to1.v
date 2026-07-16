// Lab 1-3 Testbench: 2:1 MUX
`timescale 1ns/1ps

module tb_mux2to1;
    reg  [1:0] in;
    reg        sel;
    wire       out;

    mux2to1 uut (.in(in), .sel(sel), .out(out));

    initial begin
        $dumpfile("lab1_3_mux2to1.vcd");
        $dumpvars(0, tb_mux2to1);

        $display("in[1] in[0] sel | out");
        $display("--------------------|----");

        in = 2'b00; sel = 0; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b01; sel = 0; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b10; sel = 0; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b11; sel = 0; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b00; sel = 1; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b01; sel = 1; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b10; sel = 1; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        in = 2'b11; sel = 1; #10;
        $display("  %b     %b    %b  |  %b", in[1], in[0], sel, out);

        $display("Simulation complete.");
        $finish;
    end
endmodule
