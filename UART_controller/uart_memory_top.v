`timescale 1ns/1ps

module uart_memory_top
(
    input  clk,
    input  rst,

    // UART Interface
    input  rcv_bit,
    output xmit_bit
);

    //----------------------------------------------------------
    // UART RX -> Receive FIFO
    //----------------------------------------------------------

    wire        wr_fifo;
    wire [7:0]  wr_fifo_data;

    //----------------------------------------------------------
    // Receive FIFO -> Controller
    //----------------------------------------------------------

    wire        rd_rcv_fifo;
    wire [7:0]  rcv_fifo_data;
    wire        rcv_fifo_full;
    wire        rcv_fifo_empty;

    //----------------------------------------------------------
    // Controller -> Memory
    //----------------------------------------------------------

    wire        wr_mem;
    wire [3:0]  wr_mem_addr;
    wire [2:0]  wr_mem_data;

    wire [3:0]  rd_mem_addr;
    wire [2:0]  rd_mem_data;

    //----------------------------------------------------------
    // Controller -> Transmit FIFO
    //----------------------------------------------------------

    wire        wr_xmit_fifo;
    wire [7:0]  xmit_fifo_wr_data;

    //----------------------------------------------------------
    // Transmit FIFO -> UART TX
    //----------------------------------------------------------

    wire        rd_xmit_fifo;
    wire [7:0]  xmit_fifo_rd_data;
    wire        xmit_fifo_full;
    wire        xmit_fifo_empty;
    // reg         xmit_fifo_empty_ff ;

    //----------------------------------------------------------
    // UART Receiver
    //----------------------------------------------------------

    uart_rx_sipo u_uart_rx
    (
        .clk          (clk),
        .rst          (rst),

        .rcv_bit      (rcv_bit),

        .wr_fifo      (wr_fifo),
        .wr_fifo_data (wr_fifo_data)
    );

    //----------------------------------------------------------
    // Receive FIFO
    //----------------------------------------------------------

    fifo u_rcv_fifo
    (
        .clk      (clk),
        .rst      (rst),

        .wr_en    (wr_fifo),
        .rd_en    (rd_rcv_fifo),

        .wr_data  (wr_fifo_data),
        .rd_data  (rcv_fifo_data),

        .full     (rcv_fifo_full),
        .empty    (rcv_fifo_empty)
    );

    //----------------------------------------------------------
    // Controller
    //----------------------------------------------------------

    controller u_controller
    (
        .clk             (clk),
        .rst             (rst),

        // Receive FIFO
        .rcv_fifo_data   (rcv_fifo_data),
        .rcv_fifo_empty  (rcv_fifo_empty),
        .rd_rcv_fifo     (rd_rcv_fifo),

        // Memory
        .wr_mem          (wr_mem),
        .wr_mem_addr     (wr_mem_addr),
        .wr_mem_data     (wr_mem_data),

        .rd_mem_addr     (rd_mem_addr),
        .rd_mem_data     (rd_mem_data),

        // Transmit FIFO
        .wr_xmit_fifo    (wr_xmit_fifo),
        .xmit_fifo_data  (xmit_fifo_wr_data),
        .xmit_fifo_full  (xmit_fifo_full)
    );

    //----------------------------------------------------------
    // Dual Port Memory
    //----------------------------------------------------------

    dual_port_mem u_mem
    (
        .clk          (clk),

        .wr_mem       (wr_mem),
        .wr_mem_addr  (wr_mem_addr),
        .wr_mem_data  (wr_mem_data),

        .rd_mem_addr  (rd_mem_addr),
        .rd_mem_data  (rd_mem_data)
    );

    //----------------------------------------------------------
    // Transmit FIFO
    //----------------------------------------------------------

    fifo u_xmit_fifo
    (
        .clk      (clk),
        .rst      (rst),

        .wr_en    (wr_xmit_fifo),
        .rd_en    (rd_xmit_fifo),

        .wr_data  (xmit_fifo_wr_data),
        .rd_data  (xmit_fifo_rd_data),

        .full     (xmit_fifo_full),
        .empty    (xmit_fifo_empty)
    );

    // always @(posedge clk or posedge rst)
    // begin
    //     if (rst)
    //     begin
    //         xmit_fifo_empty_ff <= 1'b1;
    //     end
    //     else
    //     begin
    //         xmit_fifo_empty_ff <= xmit_fifo_empty;
    //     end
    // end

    //----------------------------------------------------------
    // UART Transmitter
    //----------------------------------------------------------

    uart_tx_piso u_uart_tx
    (
        .clk             (clk),
        .rst             (rst),

        .xmit_fifo_data  (xmit_fifo_rd_data),
        .xmit_fifo_empty (xmit_fifo_empty),
        .rd_xmit_fifo    (rd_xmit_fifo),

        .xmit_bit        (xmit_bit)
    );

endmodule