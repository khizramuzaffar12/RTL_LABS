// Lab 4-3: Serial Input Majority Voter
// Objective: Design a majority voter
//   It samples an input once per clock and takes three samples.
//   Sets the output to the value that is presented on the majority
//   of the clocks.
// Spec: module majority_counter(in, clk, out);


module majority_counter (in, clk, out);
    input  in, clk;
    output out;
    reg out = 1'b0;
    reg [1:0] sample_cnt = 2'd0;
    reg [1:0] one_cnt = 2'd0;
    always @ (posedge clk) begin
        if (sample_cnt == 2'd2) begin
            if ((one_cnt + in) >= 2'd2)
                out <= 1'b1;
            else
                out <= 1'b0;
            sample_cnt <= 2'd0;
            one_cnt    <= 2'd0;
        end else begin
            if (in)
                one_cnt <= one_cnt + 1'b1;
            sample_cnt <= sample_cnt + 1'b1;
        end
    end
endmodule
