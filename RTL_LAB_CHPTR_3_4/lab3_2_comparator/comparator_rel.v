// Lab 3-2
// Objective: Design a comparator with inputs a and b and outputs EQ, GT, LT
//   EQ asserted if a == b
//   GT asserted if a >  b
//   LT asserted if a <  b
// Spec: Module Name: comparator_rel
//       inputs: a[7:0], b[7:0]
//       output EQ, GT, LT

module comparator_rel (a, b, EQ, GT, LT);

    input  [7:0] a, b;
    output EQ, GT, LT;

    assign EQ = (a == b) ;
    assign GT = (a >  b) ;
    assign LT = (a <  b) ;

endmodule
