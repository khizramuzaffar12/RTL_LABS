// Lab 1-1 Testbench: Full Adder
`timescale 1ns/1ps

module tb_full_adder;
    reg  a, b, cin;
    wire sum, cout;

    // Instantiate DUT
    full_adder uut (
        .a(a), .b(b), .cin(cin),
        .sum(sum), .cout(cout)
    );

    initial begin
        $dumpfile("lab1_1_full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        $display("a b cin | sum cout");
        $display("--------|----------");

        {a, b, cin} = 3'b000; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b001; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b010; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b011; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b100; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b101; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b110; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        {a, b, cin} = 3'b111; #10;
        $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

        $display("Simulation complete.");
        $finish;
    end
endmodule
