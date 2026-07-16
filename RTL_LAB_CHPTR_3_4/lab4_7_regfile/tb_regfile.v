`timescale 1ns/1ps
module tb_regfile;
    reg  [7:0] d_in;
    reg  [3:0] addr_in;
    reg  clk, r_w;
    wire [7:0] d_out;
    integer errors;
    integer i;
    reg [7:0] mem_model [15:0];

    regfile DUT (.d_out(d_out), .d_in(d_in), .addr_in(addr_in), .r_w(r_w), .clk(clk));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        errors = 0;
        r_w = 1'b0;
        addr_in = 4'b0;
        d_in = 8'b0;
        @(posedge clk);

        // write a unique pattern into every location
        // IMPORTANT: wait for the clock edge FIRST, THEN record into mem_model
        for (i = 0; i < 16; i = i + 1) begin
            addr_in = i;
            d_in    = i * 8 + 1;
            r_w     = 1'b1;
            @(posedge clk);
            #1;
            mem_model[i] = d_in;
        end
        r_w = 1'b0;

        // read every location back and check it matches what was written
        for (i = 0; i < 16; i = i + 1) begin
            addr_in = i;
            #1;
            if (d_out !== mem_model[i]) begin
                errors = errors + 1;
                $display("ERROR: addr=%0d d_out=%h expected=%h", i, d_out, mem_model[i]);
            end else begin
                $display("PASS : addr=%0d d_out=%h", i, d_out);
            end
        end

        // back-to-back write then read at the same address
        addr_in = 4'd5;
        d_in    = 8'hAA;
        r_w     = 1'b1;
        @(posedge clk);
        r_w = 1'b0;
        #1;
        if (d_out !== 8'hAA) begin
            errors = errors + 1;
            $display("ERROR: back-to-back write/read failed, d_out=%h expected=AA", d_out);
        end else begin
            $display("PASS : back-to-back write/read, d_out=%h", d_out);
        end

        if (errors == 0)
            $display("TEST PASSED: regfile works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);
        $finish;
    end
endmodule
