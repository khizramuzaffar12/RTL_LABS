// Lab 2-4 (if-else): Compare two 8-bit inputs a and b
// Outputs: g(reater), l(ess), e(qual)

module comparator_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output reg   greater,
    output reg   less,
    output reg   equal
);
    always @(*) begin
        greater = 0;
        less    = 0;
        equal   = 0;

        if (a > b)
            greater = 1;
        else if (a == b) 
            equal  = 1;
        else
            less = 1;
    end
endmodule
