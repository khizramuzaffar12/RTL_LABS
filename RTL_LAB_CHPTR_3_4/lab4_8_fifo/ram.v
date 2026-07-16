// Simple single read-port / single write-port synchronous RAM.

module ram (clk, we, waddr, wdata, raddr, rdata);

    input        clk, we;
    input  [6:0] waddr;   // 128 entries -> 7-bit address
    input  [7:0] wdata;
    input  [6:0] raddr;
    output [7:0] rdata;

    reg [7:0] mem [127:0];

    always @ (posedge clk) begin
        if (we)
            mem[waddr] <= wdata;
    end

    assign rdata = mem[raddr]; // combinational read

endmodule
