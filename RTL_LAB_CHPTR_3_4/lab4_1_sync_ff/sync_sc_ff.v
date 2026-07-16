// Lab 4-1
// Objective: Design a flop with a synchronous set/clear functionality
// Spec: module sync_sc_ff(out, set, clear, clk);

module sync_sc_ff (out, set, clear, clk);

    output out;
    input  set, clear, clk;

    reg out;

    always @ (posedge clk) begin
        if (clear)
            out <= 1'b0;
        else if (set)
            out <= 1'b1;
    end

endmodule
