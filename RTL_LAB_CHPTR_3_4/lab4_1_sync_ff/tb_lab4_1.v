// Testbench for Lab 4-1: sync_sc_ff and counter8_setclear
// Tests the flop's set/clear behaviour, then tests the counter's
// clear -> 0, set -> 16, en -> count down behaviour

`timescale 1ns/1ps

module tb_lab4_1;

    // --- flop signals ---
    reg  set, clear, clk;
    wire out;

    // --- counter signals ---
    reg  c_clk, c_clear, c_set, c_en;
    wire [7:0] count;

    integer errors;

    sync_sc_ff FF (.out(out), .set(set), .clear(clear), .clk(clk));
    counter8_setclear CNT (.clk(c_clk), .clear(c_clear), .set(c_set), .en(c_en), .count(count));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial c_clk = 1'b0;
    always #5 c_clk = ~c_clk;

    initial begin
        errors = 0;

        // ---- test flop ----
        set = 0; clear = 0;
        @(posedge clk);

        clear = 1; set = 0;
        @(posedge clk); #1;
        if (out !== 1'b0) begin errors=errors+1; $display("ERROR: flop clear failed, out=%b", out); end
        else $display("PASS : flop cleared, out=%b", out);

        clear = 0; set = 1;
        @(posedge clk); #1;
        if (out !== 1'b1) begin errors=errors+1; $display("ERROR: flop set failed, out=%b", out); end
        else $display("PASS : flop set, out=%b", out);

        set = 0; clear = 0;
        @(posedge clk); #1;
        if (out !== 1'b1) begin errors=errors+1; $display("ERROR: flop should hold value, out=%b", out); end
        else $display("PASS : flop held value, out=%b", out);

        // ---- test counter ----
        c_clear = 1; c_set = 0; c_en = 0;
        @(posedge c_clk); #1;
        if (count !== 8'd0) begin errors=errors+1; $display("ERROR: counter clear failed, count=%0d", count); end
        else $display("PASS : counter cleared, count=%0d", count);

        c_clear = 0; c_set = 1; c_en = 0;
        @(posedge c_clk); #1;
        if (count !== 8'd16) begin errors=errors+1; $display("ERROR: counter set failed, count=%0d", count); end
        else $display("PASS : counter set to 16, count=%0d", count);

        c_set = 0; c_en = 1;
        @(posedge c_clk); #1;
        if (count !== 8'd15) begin errors=errors+1; $display("ERROR: counter did not count down, count=%0d", count); end
        else $display("PASS : counter counted down, count=%0d", count);

        @(posedge c_clk); #1;
        if (count !== 8'd14) begin errors=errors+1; $display("ERROR: counter did not count down, count=%0d", count); end
        else $display("PASS : counter counted down, count=%0d", count);

        if (errors == 0)
            $display("TEST PASSED: lab4_1 works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
