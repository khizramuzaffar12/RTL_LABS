// Barrel Shifter (used inside the ALU)
// Objective: rotate/shift a 4-bit vector A_P by an amount given in S,
//            producing B_P. Matches the slide's barrel_org example.

module barrel_org (S, A_P, B_P);

    input  [1:0] S;
    input  [3:0] A_P;
    output [3:0] B_P;

    reg [3:0] B_P;

    always @ (A_P or S) begin
        case (S)
            2'b00 : begin                 // shift by 0
                B_P <= A_P;
            end
            2'b01 : begin                 // rotate by 1
                B_P[3]   <= A_P[0];
                B_P[2:0] <= A_P[3:1];
            end
            2'b10 : begin                 // rotate by 2
                B_P[3:2] <= A_P[1:0];
                B_P[1:0] <= A_P[3:2];
            end
            2'b11 : begin                 // rotate by 3
                B_P[3:1] <= A_P[2:0];
                B_P[0]   <= A_P[3];
            end
        endcase
    end

endmodule
