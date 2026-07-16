// Lab 4-2: 8-bit Updown Counter
// Objective: Design an 8 bit counter with an up/down control input
// Spec: module counter (reset, clock, up_down, count)
//   Counter should reset on the positive edge of the reset pulse only.
//   Should count up when up_down = 1, and count down when up_down = 0.

module counter (reset, clock, up_down, count);

    input  reset, clock, up_down;
    output reg [7:0] count;

    always @ (posedge clock or posedge reset) begin

        if (reset) begin
            count <= 8'd0;
        end else if (up_down) begin
            count <= count + 8'd1;
        end else begin
            count <= count - 8'd1;
        end
    end

endmodule
