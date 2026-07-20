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

    rst = 1'b1;
    rcv_bit = 1'b1;

    repeat(5) @(posedge clk);

    rst = 1'b0;

    ////////////////////////////////////////////////////////
    // WRITE TEST
    ////////////////////////////////////////////////////////

    $display("---------------------------------------");
    $display("WRITE TEST");
    $display("---------------------------------------");

    // Command
    // Count = 1
    // Address = 2
    // Write = 1

    send_uart_byte(8'h25); // W/R = 1, addr = 2, data = 1
    repeat(10) @(posedge clk);

    if(dut.u_mem.mem[2] == 3'h1)
        $display("WRITE TEST PASSED");
    else begin
        $display("WRITE TEST FAILED");
        $display("Expected : 1");
        $display("Received : %h", dut.u_mem.mem[2]);
    end

    // Data Byte
    send_uart_byte(8'h7F); // W/R = 1, addr = 0xF, data = 3
    repeat(10) @(posedge clk);

    if(dut.u_mem.mem[15] == 3'h3)
        $display("WRITE TEST PASSED");
    else begin
        $display("WRITE TEST FAILED");
        $display("Expected : 3");
        $display("Received : %h", dut.u_mem.mem[15]);
    end

    ////////////////////////////////////////////////////////
    // READ TEST
    ////////////////////////////////////////////////////////

    $display("---------------------------------------");
    $display("READ TEST");
    $display("---------------------------------------");

    // Read one byte from address 2

    send_uart_byte(8'h04);// W/R = 0, addr = 2

    receive_uart_byte(rx_data);

    if(rx_data == 8'h24)
        $display("READ TEST PASSED");
    else begin
        $display("READ TEST FAILED");
        $display("Expected : 0x24");
        $display("Received : %h", rx_data);
    end

    ////////////////////////////////////////////////////////

    repeat(20) @(posedge clk);

    ////////////////////////////////////////////////////////
// WRITE TEST 2 : Address 0
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("WRITE TEST 2");
$display("---------------------------------------");

send_uart_byte(8'hA1);   // Data=5 Addr=0 Write=1
repeat(10) @(posedge clk);

if(dut.u_mem.mem[0] == 3'h5)
    $display("WRITE TEST 2 PASSED");
else begin
    $display("WRITE TEST 2 FAILED");
    $display("Expected : 5");
    $display("Received : %h", dut.u_mem.mem[0]);
end


////////////////////////////////////////////////////////
// WRITE TEST 3 : Address 8
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("WRITE TEST 3");
$display("---------------------------------------");

send_uart_byte(8'hD1);   // Data=6 Addr=8 Write=1
repeat(10) @(posedge clk);

if(dut.u_mem.mem[8] == 3'h6)
    $display("WRITE TEST 3 PASSED");
else
    $display("WRITE TEST 3 FAILED");


////////////////////////////////////////////////////////
// WRITE TEST 4 : Maximum Data
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("WRITE TEST 4");
$display("---------------------------------------");

send_uart_byte(8'hFF);   // Data=7 Addr=15 Write=1
repeat(10) @(posedge clk);

if(dut.u_mem.mem[15] == 3'h7)
    $display("WRITE TEST 4 PASSED");
else
    $display("WRITE TEST 4 FAILED");


////////////////////////////////////////////////////////
// READ TEST 3 : Address 8
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("READ TEST 3");
$display("---------------------------------------");

send_uart_byte(8'h10);   // Read Address=8

receive_uart_byte(rx_data);

if(rx_data == 8'hD0)
    $display("READ TEST 3 PASSED");
else begin
    $display("READ TEST 3 FAILED");
    $display("Expected : D0");
    $display("Received : %h", rx_data);
end


////////////////////////////////////////////////////////
// READ TEST 4 : Address 0
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("READ TEST 4");
$display("---------------------------------------");

send_uart_byte(8'h00);   // Read Address=0

receive_uart_byte(rx_data);

if(rx_data == 8'hA0)
    $display("READ TEST 4 PASSED");
else begin
    $display("READ TEST 4 FAILED");
    $display("Expected : A0");
    $display("Received : %h", rx_data);
end


////////////////////////////////////////////////////////
// OVERWRITE TEST
////////////////////////////////////////////////////////

$display("---------------------------------------");
$display("OVERWRITE TEST");
$display("---------------------------------------");

send_uart_byte(8'h65);   // Data=3 Addr=2 Write=1
repeat(10) @(posedge clk);

if(dut.u_mem.mem[2] == 3'h3)
    $display("OVERWRITE PASSED");
else
    $display("OVERWRITE FAILED");

    $display("---------------------------------------");
    $display("ALL TESTS COMPLETED");
    $display("---------------------------------------");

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