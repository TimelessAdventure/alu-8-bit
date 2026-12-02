`timescale 1ns/1ps

module alu_tb;
    logic [7:0] a, b, out, expected;
    logic [1:0] opcode;
    int         errors = 0;

    alu dut (.out(out), .opcode(opcode), .a(a), .b(b));

    // Reference model
    function automatic logic [7:0] ref_model(
        input logic [1:0] op,
        input logic [7:0] x, y
    );
        case (op)
            2'b00:   return x + y;
            2'b01:   return x & y;
            2'b10:   return x | y;
            2'b11:   return ~x;
            default: return 8'h00;
        endcase
    endfunction

    initial begin
        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);

        for (int op = 0; op < 4; op++)
            for (int i = 0; i < 256; i++)
                for (int j = 0; j < 256; j++) begin
                    opcode = op[1:0];
                    a      = i[7:0];
                    b      = j[7:0];
                    #1;
                    expected = ref_model(opcode, a, b);
                    if (out !== expected) begin
                        errors++;
                        if (errors <= 10)
                            $display("FAIL: op=%b a=%h b=%h out=%h expected=%h",
                                     opcode, a, b, out, expected);
                    end
                end

        if (errors == 0) $display("PASS: all 262144 combinations match");
        else             $display("FAIL: %0d mismatches", errors);
        $finish;
    end
endmodule