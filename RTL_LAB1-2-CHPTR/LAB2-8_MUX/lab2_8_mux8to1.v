// Lab 2-8: Ternary Operator - 8 to 1 MUX
// Inputs:  d0–d7 (data), sel[2:0] (select)
// Output:  out
// When sel=0 out=d0, sel=1 out=d1, sel=2 out=d2, ...

module mux8to1 (
    input  d0, d1, d2, d3,
    input  d4, d5, d6, d7,
    input  [2:0] sel,
    output out
);
    assign out = (sel == 3'd0) ? d0 :
                 (sel == 3'd1) ? d1 :
                 (sel == 3'd2) ? d2 :
                 (sel == 3'd3) ? d3 :
                 (sel == 3'd4) ? d4 :
                 (sel == 3'd5) ? d5 :
                 (sel == 3'd6) ? d6 :
                                 d7 ;
endmodule
