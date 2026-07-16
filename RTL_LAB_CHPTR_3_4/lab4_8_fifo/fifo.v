// Lab 4-8: FIFO
// Objective: Using the ram structure  construct a
//            FIFO with 128 entries, each 8 bits wide.
// Spec: module fifo(d_in, in_valid, d_out, d_out_req, clk, full, empty);
//   in_valid  : write request, pushes d_in into the FIFO
//   d_out_req : read request, pops the front of the FIFO into d_out
//   full/empty: status flags

module fifo (d_in, in_valid, d_out, d_out_req, clk, full, empty);

    input  [7:0] d_in;
    input  in_valid, d_out_req, clk;
    output [7:0] d_out;
    output full, empty;

    reg [6:0] wr_ptr, rd_ptr; // 7-bit pointers, 128 entries
    reg [7:0] fifo_cnt;       // needs to count 0-128, so 8 bits
    reg full, empty;

    wire we = in_valid && !full;
    wire re = d_out_req && !empty;

    ram U_RAM (
        .clk   (clk),
        .we    (we),
        .waddr (wr_ptr),
        .wdata (d_in),
        .raddr (rd_ptr),
        .rdata (d_out)
    );

    always @ (posedge clk) begin
        if (we)
            wr_ptr <= wr_ptr + 7'b1;

        if (re)
            rd_ptr <= rd_ptr + 7'b1;

        // update the occupancy count based on which of we/re fired
        if (we && !re)
            fifo_cnt <= fifo_cnt + 8'b1;
        else if (re && !we)
            fifo_cnt <= fifo_cnt - 8'b1;
        // if both fire together, count stays the same (one in, one out)
    end

    always @ (*) begin
        full  = (fifo_cnt == 8'd128);
        empty = (fifo_cnt == 8'd0);
    end

    initial begin
        wr_ptr   = 7'b0;
        rd_ptr   = 7'b0;
        fifo_cnt = 8'b0;
    end

endmodule
