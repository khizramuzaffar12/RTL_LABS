// Lab 2-6: Design an 8-bit Shifter
// Inputs: CLK, SHL (Shift Left), SHR (Shift Right), Load
// On each clock edge:
//   Load=1           -> load din into register
//   SHL=1, SHR=0    -> shift left by 1
//   SHL=0, SHR=1    -> shift right by 1
//   SHL=0, SHR=0    -> hold

module shifter_8bit (
    input        clk,
    input        load,
    input        shl,
    input        shr,
    input  [7:0] din,
    output reg [7:0] dout
);
    always @(posedge clk) begin
        if (load)
            dout <= din;
        else if (shl)
            dout <= dout << 1;
        else if (shr)
            dout <= dout >> 1;
        
        else 
            dout <= dout;
    end
endmodule
