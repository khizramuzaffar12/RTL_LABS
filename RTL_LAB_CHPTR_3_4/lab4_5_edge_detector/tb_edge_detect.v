// Testbench for Lab 4-5: edge_detect
// Toggles insig and checks count increments correctly for
// p_edge only, n_edge only, and both asserted together.

`timescale 1ns/1ps

module tb_edge_detect;

    reg  insig, p_edge, n_edge, clk, reset;
    wire [7:0] count;

    integer errors;

    edge_detect DUT (.insig(insig), .p_edge(p_edge), .n_edge(n_edge),
                      .clk(clk), .reset(reset), .count(count));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        errors = 0;
        reset  = 1'b1;
        insig  = 1'b0;
        p_edge = 1'b0;
        n_edge = 1'b0;
        @(posedge clk); #1;
        reset = 1'b0;

        // ---- Test 1: p_edge only, expect count to go up only on 0->1 ----
        p_edge = 1'b1; n_edge = 1'b0;

        insig = 1'b1; #1; @(posedge clk); #1; // rising edge -> count should be 1
        if (count !== 8'd1) begin errors=errors+1; $display("ERROR: expected count=1 got %0d", count); end
        else $display("PASS : p_edge count=%0d", count);

        insig = 1'b0; #1; @(posedge clk); #1; // falling edge -> should NOT count
        if (count !== 8'd1) begin errors=errors+1; $display("ERROR: expected count=1 got %0d", count); end
        else $display("PASS : p_edge count unchanged=%0d", count);

        insig = 1'b1; #1; @(posedge clk); #1; // rising edge again -> count = 2
        if (count !== 8'd2) begin errors=errors+1; $display("ERROR: expected count=2 got %0d", count); end
        else $display("PASS : p_edge count=%0d", count);

        // ---- Test 2: reset then test n_edge only ----
        reset = 1'b1; #1; @(posedge clk); #1;
        reset = 1'b0;
        p_edge = 1'b0; n_edge = 1'b1;
        insig = 1'b1; #1; @(posedge clk); #1; // rising edge, ignored by n_edge -> count stays 0
        insig = 1'b0; #1; @(posedge clk); #1; // falling edge -> count = 1
        if (count !== 8'd1) begin errors=errors+1; $display("ERROR: expected count=1 got %0d", count); end
        else $display("PASS : n_edge count=%0d", count);

        // ---- Test 3: reset then test both edges ----
        reset = 1'b1; #1; @(posedge clk); #1;
        reset = 1'b0;
        p_edge = 1'b1; n_edge = 1'b1;
        insig = 1'b1; #1; @(posedge clk); #1; // rising -> count=1
        insig = 1'b0; #1; @(posedge clk); #1; // falling -> count=2
        if (count !== 8'd2) begin errors=errors+1; $display("ERROR: expected count=2 got %0d", count); end
        else $display("PASS : both edges count=%0d", count);

        if (errors == 0)
            $display("TEST PASSED: edge_detect works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
