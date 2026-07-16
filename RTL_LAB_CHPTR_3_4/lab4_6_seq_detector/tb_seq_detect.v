// Testbench for Lab 4-6: seq_detect
// Streams in both target sequences (0110 and 0101) back-to-back
// (non-overlapping, as required by the spec) and checks that
// out pulses high for exactly one clock at the end of each match.

`timescale 1ns/1ps

module tb_seq_detect;

    reg  in_wire, clk, reset;
    wire out;

    integer errors;
    integer i;

    seq_detect DUT (.in_wire(in_wire), .out(out), .clk(clk), .reset(reset));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task send_bit(input b, input exp_out);
        begin
            in_wire = b;
            @(posedge clk); #1;
            if (out !== exp_out) begin
                errors = errors + 1;
                $display("ERROR: bit=%b out=%b expected=%b at time %0t", b, out, exp_out, $time);
            end else begin
                $display("PASS : bit=%b out=%b", b, out);
            end
        end
    endtask

    initial begin
        errors = 0;
        reset  = 1'b1;
        in_wire = 1'b0;
        @(posedge clk);
        reset = 1'b0;

        // send "0110" -> expect out=1 only on the last bit
        send_bit(1'b0, 1'b0);
        send_bit(1'b1, 1'b0);
        send_bit(1'b1, 1'b0);
        send_bit(1'b0, 1'b1); // match!

        // reset shift reg cleanly before next sequence (non-overlapping)
        reset = 1'b1; @(posedge clk); #1; reset = 1'b0;

        // send "0101" -> expect out=1 only on the last bit
        send_bit(1'b0, 1'b0);
        send_bit(1'b1, 1'b0);
        send_bit(1'b0, 1'b0);
        send_bit(1'b1, 1'b1); // match!

        // reset then send a non-matching sequence, expect no pulse
        reset = 1'b1; @(posedge clk); #1; reset = 1'b0;
        send_bit(1'b1, 1'b0);
        send_bit(1'b1, 1'b0);
        send_bit(1'b1, 1'b0);
        send_bit(1'b1, 1'b0);

        if (errors == 0)
            $display("TEST PASSED: seq_detect works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
