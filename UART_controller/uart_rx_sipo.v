`timescale 1ns/1ps

module uart_rx_sipo
(
    input            clk,
    input            rst,

    input            rcv_bit,

    output reg       wr_fifo,
    output reg [7:0] wr_fifo_data
);

    localparam IDLE = 2'd0,
               DATA = 2'd1,
               STOP = 2'd2;

    reg [1:0] state;

    reg [7:0] shift_reg;
    reg [2:0] bit_cnt;

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            state        <= IDLE;
            shift_reg    <= 8'd0;
            bit_cnt      <= 3'd0;

            wr_fifo      <= 1'b0;
            wr_fifo_data <= 8'd0;

        end
        else begin

            wr_fifo <= 1'b0;

            case(state)

                //------------------------------------------
                // Wait for Start Bit
                //------------------------------------------

                IDLE: begin

                    if(rcv_bit == 1'b0) begin
                        bit_cnt <= 3'd0;
                        state   <= DATA;
                    end

                end

                //------------------------------------------
                // Receive Data
                //------------------------------------------

                DATA: begin

                    shift_reg <= {rcv_bit, shift_reg[7:1]};

                    if(bit_cnt == 3'd7)
                        state <= STOP;
                    else
                        bit_cnt <= bit_cnt + 1'b1;

                end

                //------------------------------------------
                // Stop Bit
                //------------------------------------------

                STOP: begin

                    if(rcv_bit) begin
                        wr_fifo      <= 1'b1;
                        wr_fifo_data <= shift_reg;
                    end

                    state <= IDLE;

                end

            endcase

        end

    end

endmodule