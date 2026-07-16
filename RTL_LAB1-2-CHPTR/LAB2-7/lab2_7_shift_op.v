// Lab 2-7: Shift Operator
// Copy and explain the following module's functionality:
//   always @ (posedge clock)
//       regA[3:0] <= i*b1 << 3;
//
// Explanation:
//   On every rising edge of clock, regA[3:0] is assigned
//   the value of (i * b1) shifted LEFT by 3 positions.
//   Shifting left by 3 is equivalent to multiplying by 8.
//   So regA = i * b1 * 8

module shift_op (
    input        clock,
    input  [3:0] i,
    input  [3:0] b1,
    output reg [3:0] regA
);
    always @(posedge clock) begin
        // Multiply i by b1, then shift left by 3 (multiply by 8)
        regA[3:0] <= (i * b1) << 3;
    end
endmodule
