// Testbench for Lab 4-8: fifo
// Pushes a handful of values, checks empty/full flags, pops them
// back out in order (FIFO order), and fills the FIFO completely
// to check the full flag.
//
// Note on timing: d_out always shows the current head of the FIFO.
// Asserting d_out_req for one clock pops that head and advances to
// the next entry on the following clock. So we sample d_out BEFORE
// each pop request takes effect (peek-then-pop).

`timescale 1ns/1ps

module tb_fifo;

    reg  [7:0] d_in;
    reg  in_valid, d_out_req, clk;
    wire [7:0] d_out;
    wire full, empty;

    integer errors;
    integer i;

    fifo DUT (.d_in(d_in), .in_valid(in_valid), .d_out(d_out),
              .d_out_req(d_out_req), .clk(clk), .full(full), .empty(empty));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task push(input [7:0] val);
        begin
            d_in = val;
            in_valid = 1'b1;
            @(posedge clk); #1;
            in_valid = 1'b0;
        end
    endtask

    // samples d_out (the current head) BEFORE popping, then pops it
    task pop_and_expect(input [7:0] exp);
        begin
            #0;
            if (d_out !== exp) begin
                errors = errors + 1;
                $display("ERROR: peeked d_out=%h expected=%h", d_out, exp);
            end else begin
                $display("PASS : popped %h", d_out);
            end
            d_out_req = 1'b1;
            @(posedge clk); #1;
            d_out_req = 1'b0;
        end
    endtask

    initial begin
        errors    = 0;
        in_valid  = 1'b0;
        d_out_req = 1'b0;
        d_in      = 8'b0;
        @(posedge clk); #1;

        if (empty !== 1'b1) begin errors=errors+1; $display("ERROR: FIFO should start empty"); end
        else $display("PASS : FIFO starts empty");

        // push 5 values
        push(8'h11);
        push(8'h22);
        push(8'h33);
        push(8'h44);
        push(8'h55);

        if (empty !== 1'b0) begin errors=errors+1; $display("ERROR: FIFO should not be empty after pushes"); end
        else $display("PASS : FIFO not empty after pushes");

        // pop them back out, should come out in the same order (FIFO)
        pop_and_expect(8'h11);
        pop_and_expect(8'h22);
        pop_and_expect(8'h33);
        pop_and_expect(8'h44);
        pop_and_expect(8'h55);

        if (empty !== 1'b1) begin errors=errors+1; $display("ERROR: FIFO should be empty again"); end
        else $display("PASS : FIFO empty again after popping everything");

        // now fill the FIFO completely to check the full flag (128 entries)
        for (i = 0; i < 128; i = i + 1) begin
            push(i[7:0]);
        end

        if (full !== 1'b1) begin
            errors = errors + 1;
            $display("ERROR: FIFO should be full after 128 pushes");
        end else begin
            $display("PASS : FIFO full after 128 pushes");
        end

        // pop everything back out and check order + empty flag at the end
        for (i = 0; i < 128; i = i + 1) begin
            pop_and_expect(i[7:0]);
        end

        if (empty !== 1'b1) begin
            errors = errors + 1;
            $display("ERROR: FIFO should be empty after full drain");
        end else begin
            $display("PASS : FIFO empty after full drain of 128 entries");
        end

        if (errors == 0)
            $display("TEST PASSED: fifo works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
