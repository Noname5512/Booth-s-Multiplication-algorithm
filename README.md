# Booth's Multiplication algorithm using verilog

A small practice project implementing a 16-bit signed multiplier using Booth's algorithm in Verilog.

## Files
- `datapath.v` — Datapath containing the 16-bit shift registers (`A`, `Q`), multiplicand register (`M`), 16-bit ALU (add/subtract), `Q[-1]` flip-flop, and 5-bit down counter.
- `controller.v` — FSM controller driving the datapath control signals.
- `tb_booth.v` — Testbench for verifying signed multiplication cases.

## Running Simulation (Icarus Verilog)
```bash
iverilog -o booth_sim datapath.v tb_booth.v
vvp booth_sim