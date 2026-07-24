`timescale 1ns/1ps

module dual_port_mem
#(
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8
)
(
    input                       clk,

    // Write Port
    input                       wr_mem,
    input  [ADDR_WIDTH-1:0]     wr_mem_addr,
    input  [DATA_WIDTH-1:0]     wr_mem_data,

    // Read Port
    input  [ADDR_WIDTH-1:0]     rd_mem_addr,
    output [DATA_WIDTH-1:0]     rd_mem_data
);

    localparam DEPTH = (1 << ADDR_WIDTH);

    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    integer i;

    //----------------------------------------------------------
    // Write Port
    //----------------------------------------------------------

    always @(posedge clk) begin
        if (wr_mem)
            mem[wr_mem_addr] <= wr_mem_data;
        else
            mem <= mem;
    end

    //----------------------------------------------------------
    // Read Port (Combinational)
    //----------------------------------------------------------

    assign rd_mem_data = mem[rd_mem_addr];

endmodule