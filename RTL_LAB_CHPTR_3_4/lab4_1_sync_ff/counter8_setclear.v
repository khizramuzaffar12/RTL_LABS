// Lab 4-1 (continued)
// Create an 8-bit counter:
//   clear : clears the value of the counter to zero
//   set   : sets the count at 16
//   en    : enables the counter to count down

module counter8_setclear (clk, clear, set, en, count);

    input  clk, clear, set, en;
    output [7:0] count;

    reg [7:0] count;

    always @ (posedge clk) begin
        if (clear)
            count <= 8'd0;
        else if (set)
            count <= 8'd16;
        else if (en)
            count <= count - 8'd1;
    end

endmodule
