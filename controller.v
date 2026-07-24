`timescale 1ns/1ps

module controller
(
    input             clk,
    input             rst,

    //----------------------------------------------------------
    // Receive FIFO
    //----------------------------------------------------------
    input      [7:0]  rcv_fifo_data,
    input             rcv_fifo_empty,
    output reg        rd_rcv_fifo,

    //----------------------------------------------------------
    // Memory
    //----------------------------------------------------------
    output reg        wr_mem,
    output reg [3:0]  wr_mem_addr,
    output reg [7:0]  wr_mem_data,

    output reg [3:0]  rd_mem_addr,
    input      [7:0]  rd_mem_data,

    //----------------------------------------------------------
    // Transmit FIFO
    //----------------------------------------------------------
    input             piso_busy,
    output reg        wr_xmit_fifo,
    output reg        rd_xmit_fifo,
    output reg        load_ps,
    output reg [7:0]  xmit_fifo_data,

    input             xmit_fifo_full,
    input             xmit_fifo_empty
);

    //----------------------------------------------------------
    // FSM States
    //----------------------------------------------------------

    localparam IDLE             = 3'd0,
               DECODE           = 3'd1,
               RCV_FIFO_DATA    = 3'd2,
               WRITE_DATA       = 3'd3,
               READ_DATA        = 3'd4,
               TRX_FIFO         = 3'd5,
               LOAD_PISO        = 3'd6;

    reg [2:0] state;

    //----------------------------------------------------------
    // Registers
    //----------------------------------------------------------

    reg        rw;
    reg [2:0]  count;
    reg [3:0]  address;

    //----------------------------------------------------------
    // FSM
    //----------------------------------------------------------

    always @(posedge clk or posedge rst)
    begin

        if(rst)
        begin

            state <= IDLE;

            rd_rcv_fifo    <= 1'b0;

            wr_mem         <= 1'b0;
            wr_mem_addr    <= 4'd0;
            wr_mem_data    <= 8'd0;

            rd_mem_addr    <= 4'd0;

            wr_xmit_fifo   <= 1'b0;
            rd_xmit_fifo   <= 1'b0;
            load_ps        <= 1'b0;
            xmit_fifo_data <= 8'd0;

            rw             <= 1'b0;
            count          <= 3'd0;
            address        <= 4'd0;

        end
        else
        begin

            //--------------------------------------------------
            // Default outputs
            //--------------------------------------------------

            rd_rcv_fifo   <= 1'b0;
            wr_mem        <= 1'b0;

            wr_xmit_fifo  <= 1'b0;
            rd_xmit_fifo  <= 1'b0;
            load_ps       <= 1'b0;

            case(state)

            //--------------------------------------------------
            // Wait for Command
            //--------------------------------------------------

            IDLE:
            begin
                if(!rcv_fifo_empty)
                begin
                    rd_rcv_fifo <= 1'b1;
                    state <= DECODE;
                end
            end

            //--------------------------------------------------
            // Decode Command
            //--------------------------------------------------

            DECODE:
            begin

                rw      <= rcv_fifo_data[0];
                address <= rcv_fifo_data[4:1];
                count   <= rcv_fifo_data[7:5];

                if(rcv_fifo_data[0])
                    state <= RCV_FIFO_DATA;
                else
                    state <= READ_DATA;

            end

            //--------------------------------------------------
            // Burst Write
            //--------------------------------------------------
            RCV_FIFO_DATA:
            begin
                wr_mem      <= 1'b0;
                rd_rcv_fifo <= 1'b0;
                if(count == 0)
                begin
                    state <= IDLE;
                end
                else if(!rcv_fifo_empty)
                begin
                    rd_rcv_fifo <= 1'b1;
                    state       <= WRITE_DATA;
                end
            end
            WRITE_DATA:
            begin
                wr_mem      <= 1'b0;
                rd_rcv_fifo <= 1'b0;
                wr_mem      <= 1'b1;
                wr_mem_addr <= address;
                wr_mem_data <= rcv_fifo_data;
                address <= address + 1'b1;
                count   <= count - 1'b1;
                state   <= RCV_FIFO_DATA;
            end

            //--------------------------------------------------
            // Burst Read
            //--------------------------------------------------

            READ_DATA:
            begin

                if(count == 0)
                begin
                    state <= IDLE;
                end
                else if(!xmit_fifo_full)
                begin

                    rd_mem_addr    <= address;
                    address <= address + 1'b1;
                    count   <= count - 1'b1;
                    state <= TRX_FIFO;

                end

            end

            TRX_FIFO:
            begin
                wr_xmit_fifo   <= 1'b1;
                xmit_fifo_data <= rd_mem_data;
                state <= LOAD_PISO;
            end

            //--------------------------------------------------
            // Pop TX FIFO and Load PISO
            //--------------------------------------------------

            LOAD_PISO:
            begin

                if(!piso_busy && !xmit_fifo_empty)
                begin
                    rd_xmit_fifo <= 1'b1;
                    load_ps      <= 1'b1;

                    if(count == 0)
                        state <= IDLE;
                    else
                        state <= READ_DATA;
                end

            end

            endcase

        end

    end

endmodule