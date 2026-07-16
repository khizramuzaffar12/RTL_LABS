// Testbench for the ALU
// Runs each opcode once with directed values, then prints results
// in a clear, human-readable format.
`timescale 1ns/1ps
module tb_alu;
    reg  [31:0] A, B;
    reg  [3:0]  Opcode;
    reg         Reset, clock;
    wire [31:0] Dout;
    wire        Zero, Overflow, CarryOut;
    integer errors;
    reg [31:0] expected;

    alu DUT (
        .A(A), .B(B), .Opcode(Opcode), .Reset(Reset), .clock(clock),
        .Dout(Dout), .Zero(Zero), .Overflow(Overflow), .CarryOut(CarryOut)
    );

    initial clock = 1'b0;
    always #5 clock = ~clock;

    function [8*20-1:0] opname(input [3:0] op);
        begin
            case (op)
                4'b0000: opname = "ADD";
                4'b0001: opname = "SUBTRACT";
                4'b0010: opname = "AND";
                4'b0011: opname = "OR";
                4'b0100: opname = "XOR";
                4'b0101: opname = "SHIFT_LEFT";
                4'b0110: opname = "SHIFT_RIGHT";
                4'b0111: opname = "BARREL_SHIFT_LEFT";
                default: opname = "UNKNOWN";
            endcase
        end
    endfunction

    task apply(input [31:0] a_val, input [31:0] b_val, input [3:0] op, input [31:0] exp);
        begin
            A = a_val; B = b_val; Opcode = op;
            @(posedge clock);
            #1;
            expected = exp;
            $display("--------------------------------------------------");
            $display("Opcode      : %0d (%0s)", op, opname(op));
            $display("Operand A   : %0d (0x%h)", a_val, a_val);
            $display("Operand B   : %0d (0x%h)", b_val, b_val);
            $display("Result      : %0d (0x%h)", Dout, Dout);
            if (Dout !== expected) begin
                errors = errors + 1;
                $display("Expected    : %0d (0x%h)", expected, expected);
                $display("STATUS      : FAIL");
            end else begin
                $display("STATUS      : PASS");
            end
        end
    endtask

    initial begin
        errors = 0;
        Reset  = 1'b1;
        A = 0; B = 0; Opcode = 0;
        @(posedge clock);
        Reset = 1'b0;

        apply(32'd10, 32'd5, 4'b0000, 32'd15);                          // ADD
        apply(32'd10, 32'd5, 4'b0001, 32'd5);                           // SUB
        apply(32'hFF00_FF00, 32'h0F0F_0F0F, 4'b0010, 32'h0F00_0F00);    // AND
        apply(32'hFF00_0000, 32'h00FF_0000, 4'b0011, 32'hFFFF_0000);    // OR
        apply(32'hFFFF_FFFF, 32'h0000_FFFF, 4'b0100, 32'hFFFF_0000);    // XOR
        apply(32'h0000_0001, 32'd4,          4'b0101, 32'h0000_0010);   // SHL
        apply(32'h0000_0010, 32'd4,          4'b0110, 32'h0000_0001);   // SHR
        apply(32'h8000_0000, 32'd1,          4'b0111, 32'h0000_0001);   // ROTL

        $display("--------------------------------------------------");
        if (errors == 0)
            $display("TEST PASSED: alu works correctly");
        else
            $display("TEST FAILED: %0d errors found", errors);
        $finish;
    end
endmodule
