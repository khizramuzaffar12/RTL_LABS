// Testbench for Lab 3-1 : 8-to-1 mux
// Just throws random values on all 8 inputs, walks sel through 0-7
// and checks dout against the expected input.

`timescale 1ns/1ps

module tb_mux8to1;

    reg  [4:0] a0, a1, a2, a3, a4, a5, a6, a7;
    reg  [2:0] sel;
    wire [4:0] dout;

    reg  [4:0] expected;
    integer i;
    integer errors;

    mux8to1 DUT (
        .a0(a0), .a1(a1), .a2(a2), .a3(a3),
        .a4(a4), .a5(a5), .a6(a6), .a7(a7),
        .sel(sel), .dout(dout)
    );

    initial begin
        errors = 0;

        a0 = 5'h01; a1 = 5'h02; a2 = 5'h03; a3 = 5'h04;
        a4 = 5'h05; a5 = 5'h06; a6 = 5'h07; a7 = 5'h08;

        for (i = 0; i < 8; i = i + 1) begin
            sel = i;
            #10;
            case (sel)
                3'd0: expected = a0;
                3'd1: expected = a1;
                3'd2: expected = a2;
                3'd3: expected = a3;
                3'd4: expected = a4;
                3'd5: expected = a5;
                3'd6: expected = a6;
                3'd7: expected = a7;
            endcase

            if (dout !== expected) begin
                errors = errors + 1;
                $display("ERROR: sel=%0d dout=%0h expected=%0h at time %0t", sel, dout, expected, $time);
            end else begin
                $display("PASS : sel=%0d dout=%0h", sel, dout);
            end
        end

        if (errors == 0)
            $display("TEST PASSED: mux8to1 works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
