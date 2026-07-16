// Testbench for Lab 3-6: mult3
// Sweeps all possible 6-bit input values with en=1, and checks en=0
// forces the output to zero.

`timescale 1ns/1ps

module tb_mult3;

    reg  en;
    reg  [5:0] mult_in;
    wire [7:0] mult_out;

    integer errors;
    integer i;
    reg [7:0] expected;

    mult3 DUT (.mult_in(mult_in), .en(en), .mult_out(mult_out));

    initial begin
        errors = 0;
        en = 1'b1;

        for (i = 0; i < 64; i = i + 1) begin
            mult_in = i;
            #5;
            expected = i * 3;
            if (mult_out !== expected) begin
                errors = errors + 1;
                $display("ERROR: mult_in=%0d mult_out=%0d expected=%0d", mult_in, mult_out, expected);
            end
        end
        $display("Swept all 64 input values with en=1");

        // en = 0 -> output must be 0
        en = 1'b0;
        mult_in = 6'd10;
        #5;
        if (mult_out !== 8'b0) begin
            errors = errors + 1;
            $display("ERROR: en=0 but mult_out=%0d, expected 0", mult_out);
        end

        if (errors == 0)
            $display("TEST PASSED: mult3 works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
