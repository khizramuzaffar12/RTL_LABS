// Lab 3-1: Design an ALU
// Objective: Write a simple Arithmetic Logic Unit
// Spec:
//   ALU does ADD, SUBTRACT, AND, OR, XOR, SHIFT RIGHT, SHIFT LEFT,
//   and a BARREL SHIFTER (rotate)
//   Input and output data are 32-bit words
//   The opcode is a 4 bit word
//
// Opcode map (my own encoding since the spec doesn't fix one):
//   4'b0000 : ADD
//   4'b0001 : SUBTRACT
//   4'b0010 : AND
//   4'b0011 : OR
//   4'b0100 : XOR
//   4'b0101 : SHIFT LEFT   (logical, amount = B[4:0])
//   4'b0110 : SHIFT RIGHT  (logical, amount = B[4:0])
//   4'b0111 : ROTATE LEFT  (barrel shifter, amount = B[4:0])
//   others  : result = 0

module alu (A, B, Opcode, Reset, clock, Dout, Zero, Overflow, CarryOut);

    input  [31:0] A, B;
    input  [3:0]  Opcode;
    input         Reset, clock;
    output [31:0] Dout;
    output        Zero, Overflow, CarryOut;

    reg [31:0] Dout;
    reg        Zero, Overflow, CarryOut;

    reg [32:0] add_result;   // 33 bits to catch carry out
    reg [32:0] sub_result;

    always @ (posedge clock) begin
        if (Reset) begin
            Dout     <= 32'b0;
            Zero     <= 1'b0;
            Overflow <= 1'b0;
            CarryOut <= 1'b0;
        end else begin
            add_result = {1'b0, A} + {1'b0, B};
            sub_result = {1'b0, A} - {1'b0, B};

            case (Opcode)
                4'b0000 : begin // ADD
                    Dout     <= add_result[31:0];
                    CarryOut <= add_result[32];
                    Overflow <= (A[31] == B[31]) && (add_result[31] != A[31]);
                end
                4'b0001 : begin // SUBTRACT
                    Dout     <= sub_result[31:0];
                    CarryOut <= sub_result[32];
                    Overflow <= (A[31] != B[31]) && (sub_result[31] != A[31]);
                end
                4'b0010 : begin // AND
                    Dout     <= A & B;
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                4'b0011 : begin // OR
                    Dout     <= A | B;
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                4'b0100 : begin // XOR
                    Dout     <= A ^ B;
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                4'b0101 : begin // SHIFT LEFT
                    Dout     <= A << B[4:0];
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                4'b0110 : begin // SHIFT RIGHT
                    Dout     <= A >> B[4:0];
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                4'b0111 : begin // ROTATE LEFT (barrel style)
                    Dout     <= (A << B[4:0]) | (A >> (32 - B[4:0]));
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
                default : begin
                    Dout     <= 32'b0;
                    CarryOut <= 1'b0;
                    Overflow <= 1'b0;
                end
            endcase

            Zero <= (Dout == 32'b0);
        end
    end

endmodule
