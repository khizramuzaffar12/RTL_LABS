// Testbench for Lab 3-2: comparator_rel
// Directed corner cases + random tests

`timescale 1ns/1ps

module tb_comparator_rel;

    reg  [7:0] a, b;
    wire EQ, GT, LT;
    integer errors;
    integer i;

    comparator_rel DUT (.a(a), .b(b), .EQ(EQ), .GT(GT), .LT(LT));

    task check;
        begin
            #5;
            if (a == b) begin
                if (!(EQ==1 && GT==0 && LT==0)) begin
                    errors = errors + 1;
                    $display("ERROR: a=%0d b=%0d EQ=%b GT=%b LT=%b (expected EQ)", a, b, EQ, GT, LT);
                end
            end else if (a > b) begin
                if (!(EQ==0 && GT==1 && LT==0)) begin
                    errors = errors + 1;
                    $display("ERROR: a=%0d b=%0d EQ=%b GT=%b LT=%b (expected GT)", a, b, EQ, GT, LT);
                end
            end else begin
                if (!(EQ==0 && GT==0 && LT==1)) begin
                    errors = errors + 1;
                    $display("ERROR: a=%0d b=%0d EQ=%b GT=%b LT=%b (expected LT)", a, b, EQ, GT, LT);
                end
            end
        end
    endtask

    initial begin
        errors = 0;

        // directed corner cases
        a = 8'd0;   b = 8'd0;   check;
        a = 8'd255; b = 8'd255; check;
        a = 8'd0;   b = 8'd255; check;
        a = 8'd255; b = 8'd0;   check;
        a = 8'd100; b = 8'd100; check;
        a = 8'd100; b = 8'd101; check;
        a = 8'd101; b = 8'd100; check;

        // random tests
        for (i = 0; i < 50; i = i + 1) begin
            a = $random;
            b = $random;
            check;
        end

        if (errors == 0)
            $display("TEST PASSED: comparator_rel works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
