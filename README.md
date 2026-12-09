# Verilog Digital Stopwatch Controller

A modular, synthesizable RTL digital stopwatch implemented in Verilog HDL and verified in Xilinx Vivado.

## Architecture
- `clkgen_proj.v` – Programmable modulo clock divider generating a periodic enable tick from a master clock.
- `counter_proj.v` – Cascaded 00–59 BCD counters with synchronous reset and pause/resume control.
- `seg7dec_proj.v` – Combinational 4-bit BCD to 7-segment display decoder.
- `stopwatch_proj.v` – Top-level structural wrapper integrating the clock divider, counters, and decoders.
- `stopwatchtb_proj.v` – Self-checking testbench verifying counter rollovers, reset behavior, and pause control.

## Simulation Waveform
![Simulation Waveform](Simulationwaveform.jpg)
