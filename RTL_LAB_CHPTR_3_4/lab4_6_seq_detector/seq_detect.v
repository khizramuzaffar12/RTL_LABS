// Lab 4-6: Sequence Detector
// Objective: Design a detector to detect 0110 or 0101 sequence.
// Instructions: circuit outputs a 1 for one clock cycle when either
//               sequence is detected. Sequences will not overlap.
// Spec: module seq_detect (in_wire, out, clk, reset);
//
// Implementation: simple Moore FSM shifting in_wire into insig history
// and checking for both patterns.

module seq_detect (in_wire, out, clk, reset);

    input  in_wire, clk, reset;
    output out;

    reg out;
    reg [3:0] shift_reg; // holds the last 4 bits seen, MSB = oldest

    always @ (posedge clk) begin
        if (reset) begin
            shift_reg <= 4'b0;
            out       <= 1'b0;
        end else begin
            shift_reg <= {shift_reg[2:0], in_wire};

            if ({shift_reg[2:0], in_wire} == 4'b0110 ||
                {shift_reg[2:0], in_wire} == 4'b0101)
                out <= 1'b1;
            else
                out <= 1'b0;
        end
    end

endmodule
