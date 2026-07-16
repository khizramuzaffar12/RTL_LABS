// Lab 1-3: Continuous Assignment - 2:1 MUX
// Using the assign statement to write a 2:1 mux

module mux2to1 (
    input  [1:0] in,   // two 1-bit inputs packed
    input        sel,
    output       out
);
    assign out = sel ? in[1] : in[0];
    //assign out = in[sel];
endmodule
