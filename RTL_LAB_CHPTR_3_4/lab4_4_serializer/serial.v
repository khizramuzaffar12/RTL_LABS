// Lab 4-4: Serial 8-bit to 1-bit
// Objective: Design a serializer that takes in an 8 bit input every
//            8 clock cycles and supplies a single bit out every clock cycle
// Spec: module serial (bit_out, byte_in, clk, reset);
//
// Implementation note: byte_in is loaded once every 8 clocks (when
// bit_cnt wraps back to 0) and shifted out MSB-first, one bit per
// clock, for the following 8 clocks.

module serial (bit_out, byte_in, clk, reset);

    input  [7:0] byte_in;
    input  clk, reset;
    output bit_out;

    reg [7:0] shift_reg;
    reg [2:0] bit_cnt;
    reg bit_out;

    always @ (posedge clk) begin
        if (reset) begin
            shift_reg <= byte_in;
            bit_cnt   <= 3'b0;
            bit_out   <= byte_in[7];
        end else begin
            if (bit_cnt == 3'd7) begin
                // last bit of this byte was just driven out below,
                // load the next byte and drive its MSB out this cycle
                shift_reg <= byte_in;
                bit_out   <= byte_in[7];
                bit_cnt   <= 3'd0;
            end else begin
                shift_reg <= shift_reg << 1;
                bit_out   <= shift_reg[6];   // next bit down, since [7] already went out
                bit_cnt   <= bit_cnt + 3'd1;
            end
        end
    end

endmodule
