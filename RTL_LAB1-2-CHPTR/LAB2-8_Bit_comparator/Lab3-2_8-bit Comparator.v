// ============================================================
// Lab 3-2 : 8-bit Comparator
// ------------------------------------------------------------
// WHAT THIS DOES:
//   Takes two 8-bit numbers, a and b, and tells us their
//   relationship using 3 separate 1-bit flags:
//     EQ = 1 if a equals b
//     GT = 1 if a is greater than b
//     LT = 1 if a is less than b
//   Only ONE of these flags is ever 1 at a time.
// ============================================================

module comparator_rel (
    input  [7:0] a,
    input  [7:0] b,
    output reg EQ,
    output reg GT,
    output reg LT
);

    always @(*) begin
        // Default everything to 0, then set the one that's true.
        EQ = 1'b0;
        GT = 1'b0;
        LT = 1'b0;

        if (a == b)
            EQ = 1'b1;
        else if (a > b)
            GT = 1'b1;
        else
            LT = 1'b1;
    end

endmodule
