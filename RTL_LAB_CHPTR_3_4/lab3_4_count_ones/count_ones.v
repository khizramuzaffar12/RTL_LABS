// Lab 3-4
// Objective: Count one's in an 8-bit vector
// Spec:
//   num_of_ones : shows num of 1's in val after one clock cycle
//   pos         : shows the index of the first one in val after one clock cycle
// ports: VAL, RESET, CLK -> Num, pos

module count_ones (VAL, RESET, CLK, Num, pos);

    input  [7:0] VAL;
    input  RESET, CLK;
    output [3:0] Num;   // 0 to 8, needs 4 bits
    output [3:0] pos;   // index 0-7, use 4 bits (all 1's = "not found")

    reg [3:0] Num;
    reg [3:0] pos;

    integer i;
    reg [3:0] cnt;
    reg found;
    reg [3:0] first_pos;

    always @ (posedge CLK) begin
        if (RESET) begin
            Num <= 4'b0;
            pos <= 4'b0;
        end else begin
            cnt = 4'b0;
            found = 1'b0;
            first_pos = 4'hx; // default when there is no 1 in VAL

            for (i = 0; i < 8; i = i + 1) begin
                    cnt = cnt +  VAL[i];
                    if (!found && VAL[i]) begin
                        first_pos = i;
                        found = 1'b1;
                    end
                
            end

            Num <= cnt;
            pos <= first_pos;
        end
    end	

endmodule
