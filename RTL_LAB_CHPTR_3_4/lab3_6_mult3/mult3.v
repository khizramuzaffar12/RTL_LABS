// Lab 3-6 (Multiply by 3)
// Objective: Create a multiplier which multiplies a number by three
//            using synthesizable RTL and no * operator
// Spec: module mult3 (mult_in, en, mult_out);
//       input en;
//       input [5:0] mult_in;
//       output [7:0] mult_out;
//
// Implementation: x*3 = x*2 + x = (x<<1) + x. This avoids the * operator
// and is fully synthesizable using a shift and an add.

module mult3 (mult_in, en, mult_out);

    input        en;
    input  [5:0] mult_in;
    output [7:0] mult_out;

    reg [7:0] mult_out;

    always @ (mult_in or en) begin
        if (en)
            mult_out = (mult_in << 1) + mult_in;
        else
            mult_out = 8'b0;
    end

endmodule
