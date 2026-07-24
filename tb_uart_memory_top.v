`timescale 1ns/1ps

module tb_uart_memory_top;

reg clk;
reg rst;
reg rcv_bit;

wire xmit_bit;

reg [7:0] rx_data;

////////////////////////////////////////////////////////////
// DUT
////////////////////////////////////////////////////////////

uart_memory_top dut
(
    .clk      (clk),
    .rst      (rst),
    .rcv_bit  (rcv_bit),
    .xmit_bit (xmit_bit)
);

////////////////////////////////////////////////////////////
// Clock Generation
////////////////////////////////////////////////////////////

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

////////////////////////////////////////////////////////////
// UART Send Task
////////////////////////////////////////////////////////////

task send_uart_byte;
    input [7:0] data;
    integer i;
begin

    // Start Bit
    rcv_bit = 1'b0;
    @(posedge clk);

    // Data Bits (LSB First)
    for(i=0;i<8;i=i+1)
    begin
        rcv_bit = data[i];
        @(posedge clk);
    end

    // Stop Bit
    rcv_bit = 1'b1;
    @(posedge clk);

    // Idle
    @(posedge clk);

end
endtask

////////////////////////////////////////////////////////////
// UART Receive Task
////////////////////////////////////////////////////////////

task receive_uart_byte;
    output [7:0] data;
    integer i;
begin

    // Wait for Start Bit
    wait(xmit_bit == 1'b0);
    @(posedge clk);
    $display("[%0t] Start bit detected", $time);
    @(posedge clk);

    // Receive Data Bits
    for(i=0; i<8; i=i+1)
    begin
        data[i] = xmit_bit;
        $display("[%0t] Received Bit[%0d] = %b", $time, i, xmit_bit);
        @(posedge clk);
    end

    // Stop Bit
    @(posedge clk);

    $display("[%0t] Stop bit detected", $time);
    $display("[%0t] Received Byte = 0x%02h (%b)", $time, data, data);

end
endtask

////////////////////////////////////////////////////////////
// Test Sequence
////////////////////////////////////////////////////////////

initial begin

    rst     = 1'b1;
    rcv_bit = 1'b1;

    repeat(5) @(posedge clk);

    rst = 1'b0;

    ////////////////////////////////////////////////////////
    // WRITE BURST TEST
    ////////////////////////////////////////////////////////

    $display("\n========================================");
    $display("WRITE BURST TEST");
    $display("========================================");

    //------------------------------------------------------
    // Command Byte
    //
    // Count   = 4
    // Address = 2
    // Write   = 1
    //------------------------------------------------------

    send_uart_byte(8'h85);

    //------------------------------------------------------
    // Four Data Bytes
    //------------------------------------------------------

    send_uart_byte(8'h11);
    send_uart_byte(8'h22);
    send_uart_byte(8'h33);
    send_uart_byte(8'h44);

    repeat(20) @(posedge clk);

    if(dut.u_mem.mem[2] == 8'h11 &&
       dut.u_mem.mem[3] == 8'h22 &&
       dut.u_mem.mem[4] == 8'h33 &&
       dut.u_mem.mem[5] == 8'h44)
    begin
        $display("WRITE BURST TEST PASSED");
    end
    else
    begin
        $display("WRITE BURST TEST FAILED");

        $display("mem[2] = %02h", dut.u_mem.mem[2]);
        $display("mem[3] = %02h", dut.u_mem.mem[3]);
        $display("mem[4] = %02h", dut.u_mem.mem[4]);
        $display("mem[5] = %02h", dut.u_mem.mem[5]);
    end


    ////////////////////////////////////////////////////////
    // READ BURST TEST
    ////////////////////////////////////////////////////////

    $display("\n========================================");
    $display("READ BURST TEST");
    $display("========================================");

    //------------------------------------------------------
    // Command Byte
    //
    // Count   = 4
    // Address = 2
    // Read    = 0
    //------------------------------------------------------

    send_uart_byte(8'h84);

    //------------------------------------------------------
    // Receive Byte 1
    //------------------------------------------------------

    receive_uart_byte(rx_data);

    if(rx_data == 8'h11)
        $display("BYTE 1 PASSED");
    else
        $display("BYTE 1 FAILED");

    //------------------------------------------------------
    // Receive Byte 2
    //------------------------------------------------------

    receive_uart_byte(rx_data);

    if(rx_data == 8'h22)
        $display("BYTE 2 PASSED");
    else
        $display("BYTE 2 FAILED");

    //------------------------------------------------------
    // Receive Byte 3
    //------------------------------------------------------

    receive_uart_byte(rx_data);

    if(rx_data == 8'h33)
        $display("BYTE 3 PASSED");
    else
        $display("BYTE 3 FAILED");

    //------------------------------------------------------
    // Receive Byte 4
    //------------------------------------------------------

    receive_uart_byte(rx_data);

    if(rx_data == 8'h44)
        $display("BYTE 4 PASSED");
    else
        $display("BYTE 4 FAILED");


    ////////////////////////////////////////////////////////
    // SECOND WRITE TEST
    ////////////////////////////////////////////////////////

    $display("\n========================================");
    $display("SECOND WRITE TEST");
    $display("========================================");

    // Count = 2
    // Address = 10
    // Write = 1

    send_uart_byte(8'h55);

    send_uart_byte(8'hAA);
    send_uart_byte(8'hBB);

    repeat(20) @(posedge clk);

    if(dut.u_mem.mem[10] == 8'hAA &&
       dut.u_mem.mem[11] == 8'hBB)
        $display("SECOND WRITE PASSED");
    else
        $display("SECOND WRITE FAILED");


    ////////////////////////////////////////////////////////
    // SECOND READ TEST
    ////////////////////////////////////////////////////////

    $display("\n========================================");
    $display("SECOND READ TEST");
    $display("========================================");

    // Count = 2
    // Address = 10
    // Read = 0

    send_uart_byte(8'h54);

    receive_uart_byte(rx_data);

    if(rx_data == 8'hAA)
        $display("BYTE 1 PASSED");
    else
        $display("BYTE 1 FAILED");

    receive_uart_byte(rx_data);

    if(rx_data == 8'hBB)
        $display("BYTE 2 PASSED");
    else
        $display("BYTE 2 FAILED");


    ////////////////////////////////////////////////////////

    repeat(50) @(posedge clk);

    $display("\n========================================");
    $display("ALL TESTS COMPLETED");
    $display("========================================");

    $finish;

end

////////////////////////////////////////////////////////////
// Waveform Dump
////////////////////////////////////////////////////////////

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_uart_memory_top);
end

endmodule