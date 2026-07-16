// Testbench for Lab 4-3: majority_counter
// Since the DUT has no reset, sample_cnt/one_cnt start as 'x'.
// We drive enough dummy clock edges at the start (with a known "in")
// to flush the DUT into a known state before checking real results.
`timescale 1ns/1ps
module tb_majority_counter;
    reg  in, clk;
    wire out;
    integer errors;

    majority_counter DUT (.in(in), .clk(clk), .out(out));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task run_group(input a, input b, input c, input exp_out);
        begin
            in = a; @(posedge clk); #1;
            in = b; @(posedge clk); #1;
            in = c; @(posedge clk); #1;
            if (out !== exp_out) begin
                errors = errors + 1;
                $display("ERROR: samples=%0d,%0d,%0d out=%b expected=%b", a, b, c, out, exp_out);
            end else begin
                $display("PASS : samples=%0d,%0d,%0d out=%b", a, b, c, out);
            end
        end
    endtask

    initial begin
        errors = 0;
        in = 0;

        // Flush cycle: drive 3 dummy clocks with in=0 to clear the
        // unknown (x) sample_cnt/one_cnt state, since DUT has no reset.
        // sample_cnt is 2 bits, so worst case it needs at most 3 edges
        // to guarantee it wraps through sample_cnt==2 and reloads cleanly.
        in = 0; @(posedge clk); #1;
        in = 0; @(posedge clk); #1;
        in = 0; @(posedge clk); #1;

        // From here on, DUT is in a known state (sample_cnt=0, one_cnt=0)
        run_group(0, 0, 0, 1'b0); // majority 0
        run_group(1, 1, 1, 1'b1); // majority 1
        run_group(1, 1, 0, 1'b1); // majority 1
        run_group(0, 0, 1, 1'b0); // majority 0
        run_group(1, 0, 1, 1'b1); // majority 1

        if (errors == 0)
            $display("TEST PASSED: majority_counter works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end
endmodule
