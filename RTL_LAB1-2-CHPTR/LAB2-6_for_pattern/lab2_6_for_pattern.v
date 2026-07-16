// Lab 2-6 (for loop): Detect number of times '010' pattern is found
// in a 32-bit input din. Patterns can overlap.
// e.g. 01010 counts as two patterns.
// 4-bit output 'count'

module pattern_detector (
    input  [31:0] din,
    output reg [3:0] count
);
    integer i;
    reg [2:0] slice;

    always @(*) begin
        count = 0;
        for (i = 0; i <= 29; i = i + 1) begin
            // Extract 3-bit slice using shift to avoid variable part-select
            slice = (3'(din >> i)) & 3'b111; //typecasting  and  extracting  3 bits 
            if (slice == 3'b010 && count < 4'hF)
                count = count + 1;
        end
    end
endmodule
