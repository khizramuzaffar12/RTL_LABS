`timescale 1ns/1ps

module fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 16,
    parameter ADDR_WIDTH = 4
)(
    input                       clk,
    input                       rst,

    input                       wr_en,
    input                       rd_en,

    input  [DATA_WIDTH-1:0]     wr_data,
    output [DATA_WIDTH-1:0]     rd_data,

    output                      full,
    output                      empty
);

    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    reg [ADDR_WIDTH-1:0] wr_ptr;
    reg [ADDR_WIDTH-1:0] rd_ptr;
    reg [ADDR_WIDTH:0]   count;
    integer i;

    //--------------------------------------------------------
    // Status
    //--------------------------------------------------------

    assign full  = (count == DEPTH);
    assign empty = (count == 0);

    //--------------------------------------------------------
    // Asynchronous Read
    //--------------------------------------------------------

    assign rd_data = mem[rd_ptr];

    //--------------------------------------------------------
    // FIFO Logic
    //--------------------------------------------------------

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            count  <= 0;
            for (i = 0; i < DEPTH; i = i + 1)
                mem[i] <= {DATA_WIDTH{1'b0}};
        end
        else begin

            //------------------------------
            // Write
            //------------------------------

            if (wr_en && !full) begin
                mem[wr_ptr] <= wr_data;
                wr_ptr <= wr_ptr + 1'b1;
            end

            //------------------------------
            // Read
            //------------------------------

            if (rd_en && !empty)
                rd_ptr <= rd_ptr + 1'b1;

            //------------------------------
            // Count
            //------------------------------

            case ({wr_en && !full, rd_en && !empty})

                2'b10 : count <= count + 1'b1;

                2'b01 : count <= count - 1'b1;

                default : count <= count;

            endcase

        end

    end

endmodule