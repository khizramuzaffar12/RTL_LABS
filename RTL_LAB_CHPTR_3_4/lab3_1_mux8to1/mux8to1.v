// Lab 3-1
// Objective: To create mux using if-else, or case or ?: operators
// Spec: Design an 8-to-1 mux with eight inputs of 5 bits each,
//       a three bit select signal, and one 5 bit output

module mux8to1 (a0, a1, a2, a3, a4, a5, a6, a7, sel, dout);

    input  [4:0] a0, a1, a2, a3, a4, a5, a6, a7;
    input  [2:0] sel;
    output [4:0] dout;

    reg [4:0] dout;

    always @ (a0 or a1 or a2 or a3 or a4 or a5 or a6 or a7 or sel) begin
        case (sel)
            3'b000 : dout = a0;
            3'b001 : dout = a1;
            3'b010 : dout = a2;
            3'b011 : dout = a3;
            3'b100 : dout = a4;
            3'b101 : dout = a5;
            3'b110 : dout = a6;
            3'b111 : dout = a7;
            default: dout = 5'b0;
        endcase
    end

endmodule
