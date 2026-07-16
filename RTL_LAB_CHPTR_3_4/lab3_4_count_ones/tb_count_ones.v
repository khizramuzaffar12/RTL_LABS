`timescale 1ns/1ps

module tb_count_ones;

    reg  [7:0] VAL;
    reg        RESET;
    reg        CLK;

    wire [3:0] Num;
    wire [3:0] pos;

    // Instantiate DUT
    count_ones dut (
        .VAL(VAL),
        .RESET(RESET),
        .CLK(CLK),
        .Num(Num),
        .pos(pos)
    );

    // Clock Generation (10 ns period)
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    // Test Stimulus
    initial begin
        $display("-----------------------------------------------------------");
        $display("Time\tRESET\tVAL\t\tNum\tPos");
        $display("-----------------------------------------------------------");

        // Apply Reset
        RESET = 1;
        VAL   = 8'b00000000;
        #12;

        RESET = 0;

        // Test Case 1: No 1's
        VAL = 8'b00000000;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 2: Single 1 at bit0
        VAL = 8'b00000001;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 3: Single 1 at bit4
        VAL = 8'b00010000;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 4: Multiple 1's
        VAL = 8'b10110100;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 5: All 1's
        VAL = 8'b11111111;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 6: Alternating bits
        VAL = 8'b01010101;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Test Case 7: Another pattern
        VAL = 8'b10000000;
        @(posedge CLK);
        #1;
        $display("%0t\t%b\t%b\t%d\t%d", $time, RESET, VAL, Num, pos);

        // Apply Reset Again
        RESET = 1;
        @(posedge CLK);
        #1;


        $display("-----------------------------------------------------------");
        $finish;
    end

endmodule
