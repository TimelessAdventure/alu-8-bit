module add(
    output logic [7:0] sum,
    output logic cout, 
    input logic [7:0] a, b);
    assign {cout, sum} = a + b;
endmodule

module and_op(
    output logic [7:0] and_out,
    input logic [7:0] a, b);
    assign and_out=a & b;
endmodule 

module or_op(
    output logic [7:0] or_out,
    input logic [7:0] a, b);
    assign or_out=a | b;
endmodule 

module not_op (
    output logic [7:0] not_out,
    input  logic [7:0] a
);
    assign not_out = ~a;
endmodule

module mux41 (
    output logic [7:0] mux_out,
    input  logic [1:0] sel,
    input  logic [7:0] d0, d1, d2, d3
);
    always_comb begin
        case (sel)
            2'b00:   mux_out = d0;
            2'b01:   mux_out = d1;
            2'b10:   mux_out = d2;
            2'b11:   mux_out = d3;
            default: mux_out = 8'h00;
        endcase
    end
endmodule

module alu (
    output logic [7:0] out,
    input  logic [1:0] opcode,
    input  logic [7:0] a, b
);
    logic [7:0] w1, w2, w3, w4;

    add    add_1    (.sum(w1), .cout(), .a(a), .b(b));
    and_op and_op_1 (.and_out(w2), .a(a), .b(b));
    or_op  or_op_1  (.or_out(w3), .a(a), .b(b));
    not_op not_op_1 (.not_out(w4), .a(a));

    mux41  mux_1 (
        .mux_out(out),
        .sel(opcode),
        .d0(w1), .d1(w2), .d2(w3), .d3(w4)
    );
endmodule