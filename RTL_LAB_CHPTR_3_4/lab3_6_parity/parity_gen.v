// Lab 3-6 (Parity Generator)
// Objective: Create parity gen for 32 bit data which creates 4 bits
//            of parity stored in bits 32:35
// Spec: DIN[31:0] -> a 36-bit output where [31:0] = DIN and [35:32] = parity
// Implementation: split the 32 bit word into 4 bytes and generate one
// parity bit per byte (odd parity is common in real designs, but this
// lab doesn't specify odd/even, so I went with even parity per byte).

module parity_gen (CLK, DIN, DOUT);

    input        CLK;
    input  [31:0] DIN;
    output [35:0] DOUT;

    reg [35:0] DOUT;

    wire p0, p1, p2, p3;

    assign p0 = ^DIN[7:0];    // parity of byte 0
    assign p1 = ^DIN[15:8];   // parity of byte 1
    assign p2 = ^DIN[23:16];  // parity of byte 2
    assign p3 = ^DIN[31:24];  // parity of byte 3

    always @ (posedge CLK) begin
        DOUT[31:0]  <= DIN;
        DOUT[32]    <= p0;
        DOUT[33]    <= p1;
        DOUT[34]    <= p2;
        DOUT[35]    <= p3;
    end

endmodule
