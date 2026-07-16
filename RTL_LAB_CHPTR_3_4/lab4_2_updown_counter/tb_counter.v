`timescale 1ns/1ps
module tb_counter;
    reg  reset, clock, up_down;
    wire [7:0] count;
    integer errors;

    counter DUT (.reset(reset), .clock(clock), .up_down(up_down), .count(count));

    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        errors  = 0;
        reset   = 1'b0;
        up_down = 1'b1;

        @(posedge clock); #1;

        // Create a genuine posedge of reset
        #2;
        reset = 1'b1;
        #1;
        if (count !== 8'd0) begin
            errors = errors + 1;
            $display("ERROR: counter did not reset on posedge of reset, count=%0d", count);
        end else
            $display("PASS : counter reset to 0 on posedge reset, count=%0d", count);

        // Drop reset BEFORE the next clock edge so the counter can count
        reset = 1'b0;
        #1;

        @(posedge clock); #1;
        if (count !== 8'd1) begin
            errors = errors + 1;
            $display("ERROR: expected 1 got %0d", count);
        end else
            $display("PASS : count=%0d", count);

        @(posedge clock); #1;
        if (count !== 8'd2) begin
            errors = errors + 1;
            $display("ERROR: expected 2 got %0d", count);
        end else
            $display("PASS : count=%0d", count);

        up_down = 1'b0;
        @(posedge clock); #1;
        if (count !== 8'd1) begin
            errors = errors + 1;
            $display("ERROR: expected 1 got %0d", count);
        end else
            $display("PASS : counting down, count=%0d", count);

        @(posedge clock); #1;
        if (count !== 8'd0) begin
            errors = errors + 1;
            $display("ERROR: expected 0 got %0d", count);
        end else
            $display("PASS : counting down, count=%0d", count);

        if (errors == 0)
            $display("TEST PASSED: counter works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end
endmodule
