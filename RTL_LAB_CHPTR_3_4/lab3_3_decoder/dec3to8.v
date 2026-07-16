// Lab 3-3
// Objective: Build a 3-to-8 decoder
// Spec: module 3to8dec (d_in, en, d0, d1, d2, d3, d4, d5, d6, d7)
//       input [2:0] d_in;
//       input en;
//       output d0, d1, ... d7;
//

module dec3to8 (d_in, en, d0, d1, d2, d3, d4, d5, d6, d7);

    input  [2:0] d_in;
    input  en;
    output d0, d1, d2, d3, d4, d5, d6, d7;

    reg d0, d1, d2, d3, d4, d5, d6, d7;

    always @ (d_in or en) begin
        d0 = 1'b0; d1 = 1'b0; d2 = 1'b0; d3 = 1'b0;
        d4 = 1'b0; d5 = 1'b0; d6 = 1'b0; d7 = 1'b0;

        if (en) begin
            case (d_in)
                3'b000 : d0 = 1'b1;
                3'b001 : d1 = 1'b1;
                3'b010 : d2 = 1'b1;
                3'b011 : d3 = 1'b1;
                3'b100 : d4 = 1'b1;
                3'b101 : d5 = 1'b1;
                3'b110 : d6 = 1'b1;
                3'b111 : d7 = 1'b1;
            endcase
        end
    end

endmodule
