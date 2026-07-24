`timescale 1ns/1ps

module uart_tx_piso
(
    input         clk,
    input         rst,

    input         load_ps,
    input  [7:0]  xmit_fifo_data,

    output reg    piso_busy,

    output reg    xmit_bit
);

    //----------------------------------------------------------
    // FSM States
    //----------------------------------------------------------

    localparam IDLE  = 2'd0,
               START = 2'd1,
               DATA  = 2'd2,
               STOP  = 2'd3;

    reg [1:0] state;

    //----------------------------------------------------------
    // Internal Registers
    //----------------------------------------------------------

    reg [7:0] shift_reg;
    reg [2:0] bit_cnt;

    //----------------------------------------------------------
    // UART Transmitter
    //----------------------------------------------------------

    always @(posedge clk or posedge rst)
    begin

        if(rst)
        begin
            state     <= IDLE;
            shift_reg <= 8'd0;
            bit_cnt   <= 3'd0;
            xmit_bit  <= 1'b1;     // UART idle
        end
        else
        begin

            case(state)

            //--------------------------------------------------
            // Wait for load_ps
            //--------------------------------------------------

            IDLE:
            begin
                xmit_bit <= 1'b1;

                if(load_ps)
                begin
                    shift_reg <= xmit_fifo_data;
                    bit_cnt   <= 3'd0;
                    state     <= START;
                end
            end

            //--------------------------------------------------
            // Start Bit
            //--------------------------------------------------

            START:
            begin
                xmit_bit <= 1'b0;
                state    <= DATA;
            end

            //--------------------------------------------------
            // Data Bits (LSB First)
            //--------------------------------------------------

            DATA:
            begin
                xmit_bit  <= shift_reg[0];
                shift_reg <= {1'b0, shift_reg[7:1]};

                if(bit_cnt == 3'd7)
                    state <= STOP;

                bit_cnt <= bit_cnt + 1'b1;
            end

            //--------------------------------------------------
            // Stop Bit
            //--------------------------------------------------

            STOP:
            begin
                xmit_bit <= 1'b1;
                state    <= IDLE;
            end

            endcase

        end

    end

    assign piso_busy = (state != IDLE);

endmodule