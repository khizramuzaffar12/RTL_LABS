// Testbench for Lab 3-6: parity_gen
// Applies a few directed vectors + random vectors and checks
// per-byte parity one clock cycle later.

`timescale 1ns/1ps

module tb_parity_gen;

    reg  CLK;
    reg  [31:0] DIN;
    wire [35:0] DOUT;

    integer errors;
    integer i;
    reg [31:0] exp_data;
    reg exp_p0, exp_p1, exp_p2, exp_p3;

    parity_gen DUT (.CLK(CLK), .DIN(DIN), .DOUT(DOUT));

    initial CLK = 1'b0;
    always #5 CLK = ~CLK;

    task apply_and_check(input [31:0] v);
        begin
            DIN = v;
            exp_data = v;
            exp_p0 = ^v[7:0];
            exp_p1 = ^v[15:8];
            exp_p2 = ^v[23:16];
            exp_p3 = ^v[31:24];

            @(posedge CLK);
            #1;

            if (DOUT[31:0] !== exp_data || DOUT[32] !== exp_p0 ||
                DOUT[33] !== exp_p1 || DOUT[34] !== exp_p2 || DOUT[35] !== exp_p3) begin
                errors = errors + 1;
                $display("ERROR: DIN=%h DOUT=%h expected data=%h parity=%b%b%b%b",
                           v, DOUT, exp_data, exp_p3, exp_p2, exp_p1, exp_p0);
            end else begin
                $display("PASS : DIN=%h DOUT=%h", v, DOUT);
            end
        end
    endtask

    initial begin
        errors = 0;

        apply_and_check(32'h0000_0000);
        apply_and_check(32'hFFFF_FFFF);
        apply_and_check(32'hDEAD_BEEF);
        apply_and_check(32'h1234_5678);

        for (i = 0; i < 20; i = i + 1) begin
            apply_and_check({$random, $random});
        end

        if (errors == 0)
            $display("TEST PASSED: parity_gen works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
