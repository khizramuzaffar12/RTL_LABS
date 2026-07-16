// Testbench for Lab 3-3: 3-to-8 decoder
// Checks all 8 select values with en=1, then checks en=0 disables everything

`timescale 1ns/1ps

module tb_dec3to8;

    reg  [2:0] d_in;
    reg  en;
    wire d0, d1, d2, d3, d4, d5, d6, d7;
    integer errors;
    integer i;
    reg [7:0] outs;
    reg [7:0] expected;

    dec3to8 DUT (
        .d_in(d_in), .en(en),
        .d0(d0), .d1(d1), .d2(d2), .d3(d3),
        .d4(d4), .d5(d5), .d6(d6), .d7(d7)
    );

    initial begin
        errors = 0;

        en = 1'b1;
        for (i = 0; i < 8; i = i + 1) begin
            d_in = i;
            #10;
            outs = {d7, d6, d5, d4, d3, d2, d1, d0};
            expected = (8'b1 << i);
            if (outs !== expected) begin
                errors = errors + 1;
                $display("ERROR: d_in=%0d en=1 outs=%b expected=%b", d_in, outs, expected);
            end else begin
                $display("PASS : d_in=%0d en=1 outs=%b", d_in, outs);
            end
        end

        // en = 0 should disable all outputs regardless of d_in
        en = 1'b0;
        for (i = 0; i < 8; i = i + 1) begin
            d_in = i;
            #10;
            outs = {d7, d6, d5, d4, d3, d2, d1, d0};
            if (outs !== 8'b0) begin
                errors = errors + 1;
                $display("ERROR: d_in=%0d en=0 outs=%b expected=00000000", d_in, outs);
            end else begin
                $display("PASS : d_in=%0d en=0 outs=%b", d_in, outs);
            end
        end

        if (errors == 0)
            $display("TEST PASSED: dec3to8 works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
