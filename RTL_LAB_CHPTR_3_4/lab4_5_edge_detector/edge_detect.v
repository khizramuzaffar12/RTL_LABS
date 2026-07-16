// Lab 4-5: Edge Detector
// Objective: design an edge detector which counts either positive or
//            negative edges, or both.
// Instructions: 2 inputs, p_edge and n_edge
//   p_edge asserted -> count positive edges of insig
//   n_edge asserted -> count negative edges of insig
//   both asserted   -> count both edges
// Spec: module edge_detect (insig, p_edge, n_edge, clk, reset, count);

module edge_detect (insig, p_edge, n_edge, clk, reset, count);

    input  insig, p_edge, n_edge, clk, reset;
    output [7:0] count;

    reg [7:0] count;
    reg insig_d; // delayed version of insig, used to spot edges

    wire pos_edge_seen = (insig ) && (!insig_d );
    wire neg_edge_seen = (!insig ) && (insig_d );

    always @ (posedge clk) begin
        if (reset) begin
            count   <= 8'b0;
            insig_d <= 1'b0;
        end else begin
            insig_d <= insig;

            if ((p_edge && pos_edge_seen) || (n_edge && neg_edge_seen))
                count <= count + 8'b1;
        end
    end

endmodule
