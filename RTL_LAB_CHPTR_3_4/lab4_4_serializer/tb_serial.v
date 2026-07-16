// Testbench for Lab 4-4: serial (8-bit to 1-bit serializer)
// Loads a byte, then checks that bit_out streams out MSB-first
// over the next 8 clock cycles.

`timescale 1ns/1ps

module tb_serial;

    reg  [7:0] byte_in;
    reg  clk, reset;
    wire bit_out;

    integer errors;
    integer i;
    reg [7:0] shifted;

    serial DUT (.bit_out(bit_out), .byte_in(byte_in), .clk(clk), .reset(reset));

    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Call this right after the clock edge that loaded 'b' into the DUT.
    // bit_out already reflects the MSB of 'b' at that point.
    task check_byte(input [7:0] b);
        begin
            shifted = b;

            #1;
            if (bit_out !== shifted[7]) begin
                errors = errors + 1;
                $display("ERROR: byte=%b bit_index=0 bit_out=%b expected=%b", b, bit_out, shifted[7]);
            end else begin
                $display("PASS : byte=%b bit_index=0 bit_out=%b", b, bit_out);
            end
            shifted = shifted << 1;

            for (i = 1; i < 8; i = i + 1) begin
                @(posedge clk); #1;
                if (bit_out !== shifted[7]) begin
                    errors = errors + 1;
                    $display("ERROR: byte=%b bit_index=%0d bit_out=%b expected=%b",
                               b, i, bit_out, shifted[7]);
                end else begin
                    $display("PASS : byte=%b bit_index=%0d bit_out=%b", b, i, bit_out);
                end
                shifted = shifted << 1;
            end
        end
    endtask

    initial begin
        errors  = 0;
        reset   = 1'b1;
        byte_in = 8'b1011_0010;
        @(posedge clk); #1; // this edge loads byte_in under reset
        reset = 1'b0;

        check_byte(8'b1011_0010);   // bits 0..7 of byte 1 streamed out

        // present the next byte just before the load edge (bit_cnt==7 -> 0)
        byte_in = 8'b0000_1111;
        @(posedge clk);              // this is the load edge for byte 2

        check_byte(8'b0000_1111);   // bits 0..7 of byte 2 streamed out

        if (errors == 0)
            $display("TEST PASSED: serial works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);

        $finish;
    end

endmodule
