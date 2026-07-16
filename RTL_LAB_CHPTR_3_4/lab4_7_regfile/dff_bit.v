module dff_bit (d, clk, we, q);
    input  d, clk, we;
    output q;
    reg q;
    always @ (posedge clk) begin
        if (we)
            q <= d;
    end
endmodule
