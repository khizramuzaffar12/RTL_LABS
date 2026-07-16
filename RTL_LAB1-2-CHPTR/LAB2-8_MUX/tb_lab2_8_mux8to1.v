// Lab 2-8 Testbench: 8-to-1 MUX using ternary operator
`timescale 1ns/1ps

module tb_mux8to1;
    reg d0, d1, d2, d3, d4, d5, d6, d7;
    reg [2:0] sel;
    wire out;

    mux8to1 uut (
        .d0(d0), .d1(d1), .d2(d2), .d3(d3),
        .d4(d4), .d5(d5), .d6(d6), .d7(d7),
        .sel(sel), .out(out)
    );

    initial begin
        $dumpfile("lab2_8_mux8to1.vcd");
        $dumpvars(0, tb_mux8to1);

        // Set distinct data values
        d0=0; d1=1; d2=0; d3=1;
        d4=1; d5=0; d6=1; d7=0;

        $display("sel | d0=%b d1=%b d2=%b d3=%b d4=%b d5=%b d6=%b d7=%b | out | expected",
                  d0,d1,d2,d3,d4,d5,d6,d7);
        $display("----|-----------------------------------------------|-----|--------");

        sel=3'd0; #10; $display(" %1d  |                                               |  %b  |  %b (d0)", sel, out, d0);
        sel=3'd1; #10; $display(" %1d  |                                               |  %b  |  %b (d1)", sel, out, d1);
        sel=3'd2; #10; $display(" %1d  |                                               |  %b  |  %b (d2)", sel, out, d2);
        sel=3'd3; #10; $display(" %1d  |                                               |  %b  |  %b (d3)", sel, out, d3);
        sel=3'd4; #10; $display(" %1d  |                                               |  %b  |  %b (d4)", sel, out, d4);
        sel=3'd5; #10; $display(" %1d  |                                               |  %b  |  %b (d5)", sel, out, d5);
        sel=3'd6; #10; $display(" %1d  |                                               |  %b  |  %b (d6)", sel, out, d6);
        sel=3'd7; #10; $display(" %1d  |                                               |  %b  |  %b (d7)", sel, out, d7);

        $display("Simulation complete.");
        $finish;
    end
endmodule
