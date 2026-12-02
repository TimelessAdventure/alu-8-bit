# alu-8-bit
A simple SystemVerilog 8 bit Arithmetic Logic Unit with 4 operations made for fun

The operations are ADD, AND, OR, and NOT.

The inputs and outputs are 8 bit, and the opcodes are 2 bit.

## Simulate (iVerlog)
```
iverilog -g2012 -o sim alu_tb.sv alu.sv
vvp sim
gtkwave alu_tb.vcd
```
