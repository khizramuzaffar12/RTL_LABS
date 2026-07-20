`timescale 1ns/1ps

module controller
(
    input             clk,
    input             rst,

    //-----------------------------
    // Receive FIFO
    //-----------------------------
    input      [7:0]  rcv_fifo_data,
    input             rcv_fifo_empty,
    output reg        rd_rcv_fifo,

    //-----------------------------
    // Memory
    //-----------------------------
    output reg        wr_mem,
    output reg [3:0]  wr_mem_addr,
    output reg [2:0]  wr_mem_data,

    output reg [3:0]  rd_mem_addr,
    input      [2:0]  rd_mem_data,

    //-----------------------------
    // Transmit FIFO
    //-----------------------------
    output reg        wr_xmit_fifo,
    output reg [7:0]  xmit_fifo_data,
    input             xmit_fifo_full
);

    localparam IDLE   = 2'd0,
               DECODE = 2'd1,
               READ   = 2'd2;

    reg [1:0] state;

    //----------------------------------------------------------
    // Controller FSM
    //----------------------------------------------------------

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            state          <= IDLE;

            rd_rcv_fifo    <= 1'b0;

            wr_mem         <= 1'b0;
            wr_mem_addr    <= 4'd0;
            wr_mem_data    <= 3'd0;

            rd_mem_addr    <= 4'd0;

            wr_xmit_fifo   <= 1'b0;
            xmit_fifo_data <= 8'd0;

        end
        else begin

            //--------------------------------------------------
            // Default Outputs
            //--------------------------------------------------

            rd_rcv_fifo    <= 1'b0;
            wr_mem         <= 1'b0;
            wr_xmit_fifo   <= 1'b0;

            case(state)

            //--------------------------------------------------
            // Wait for Command
            //--------------------------------------------------

            IDLE: begin

                if(!rcv_fifo_empty) begin
                    rd_rcv_fifo <= 1'b1;
                    state       <= DECODE;
                end

            end

            //--------------------------------------------------
            // Decode Command
            //--------------------------------------------------

            DECODE: begin

                if(rcv_fifo_data[0]) begin

                    // Write Operation

                    wr_mem      <= 1'b1;
                    wr_mem_addr <= rcv_fifo_data[4:1];
                    wr_mem_data <= rcv_fifo_data[7:5];

                    state <= IDLE;

                end
                else begin

                    // Read Operation

                    rd_mem_addr <= rcv_fifo_data[4:1];
                    state       <= READ;

                end

            end

            //--------------------------------------------------
            // Read Memory and Push to TX FIFO
            //--------------------------------------------------

            READ: begin

                if(!xmit_fifo_full) begin

                    wr_xmit_fifo   <= 1'b1;
                    xmit_fifo_data <= {rd_mem_data, rd_mem_addr, 1'b0};

                    state <= IDLE;

                end

            end

            endcase

        end

    end

endmodule