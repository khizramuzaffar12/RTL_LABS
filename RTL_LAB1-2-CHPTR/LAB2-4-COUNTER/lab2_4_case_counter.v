// Lab 2-4 (case): 8-bit counter with 2-bit control input c
// CT | din   | Comment
// 00 | din   | Load data
// 01 |       | Decrement by 1
// 10 | din+1 | Increment by 1
// 11 | 0     | Reset

module counter_8bit (
    input        clk,
    input  [1:0] c,
    input  [7:0] din,
    output reg [7:0] dout
);
    always @(posedge clk) begin
        case (c)
            2'b00: dout <= din;       // Load data
            2'b01: dout <= dout - 1;  // Decrement by 1
            2'b10: dout <= dout + 1;  // Increment by 1
            2'b11: dout <= 8'd0;      // Reset
        endcase
    end
endmodule
