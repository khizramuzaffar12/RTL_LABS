`timescale 1ns/1ps

module uart_tx_piso
(
    input            clk,
    input            rst,

    input      [7:0] xmit_fifo_data,
    input            xmit_fifo_empty,

    output reg       rd_xmit_fifo,
    output reg       xmit_bit
);

    localparam IDLE  = 2'd0,
               DATA  = 2'd1,
               STOP  = 2'd2;

    reg [1:0] state;

    reg [7:0] shift_reg;
    reg [2:0] bit_cnt;

    always @(posedge clk or posedge rst) begin

        if(rst) begin

            state        <= IDLE;
            shift_reg    <= 8'd0;
            bit_cnt      <= 3'd0;

            rd_xmit_fifo <= 1'b0;
            xmit_bit      <= 1'b1;

        end
        else begin

            rd_xmit_fifo <= 1'b0;

            case(state)

                //------------------------------------------
                // Idle
                //------------------------------------------

                IDLE: begin

                    xmit_bit <= 1'b1;

                    if(!xmit_fifo_empty) begin

                        rd_xmit_fifo <= 1'b1;

                        shift_reg <= xmit_fifo_data;

                        bit_cnt <= 3'd0;

                        xmit_bit <= 1'b0;

                        state <= DATA;

                    end

                end

                //------------------------------------------
                // Send Data
                //------------------------------------------

                DATA: begin

                    xmit_bit <= shift_reg[0];

                    shift_reg <= {1'b0, shift_reg[7:1]};

                    if(bit_cnt == 3'd7)
                        state <= STOP;
                    else
                        bit_cnt <= bit_cnt + 1'b1;

                end

                //------------------------------------------
                // Stop Bit
                //------------------------------------------

                STOP: begin

                    xmit_bit <= 1'b1;
                    state <= IDLE;

                end

            endcase

        end

    end

endmodule