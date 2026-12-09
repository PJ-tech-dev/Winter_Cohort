# ALTRION: 32-bit RV32I ALU — V1

Baseline recorded 9 December 2026.

- Modular arithmetic, logic and shift units; hierarchical 4-bit ALU control.
- RTL simulation using Synopsys VCS: 1,112 tests passed, 0 failed (reported simulation summary).
- Synthesis using Design Compiler T-2022.03-SP5, SAED32 RVT TT, 0.78 V, -40 °C, 10 ns input-to-output constraint.

| Metric | Baseline |
|---|---:|
| Critical path delay | 6.87 ns |
| Delay-equivalent frequency | 145.56 MHz |
| Slack | +3.13 ns |
| Cell area | 1601.107195 µm² |
| Combinational cells | 672 |
| Dynamic power | 140.9812 µW |
| Leakage power | 1.9225 µW |
| Total estimated power | 142.9037 µW |
| Timing/design-rule violations | 0 |

The critical path runs from alu_ctrl[0] to zero and includes a long full-adder carry chain. Next work: tighten timing constraints, investigate carry propagation and compare against a conventional ALU.

Power is a preliminary synthesis estimate; frequency is not a measured processor clock rate. Reports are pre-layout; local library paths and host identifiers are redacted. The six original RTL modules and the testbench are included without changes.

## Source files

| File | Purpose |
| --- | --- |
| [cla_8bit.sv](rtl/cla_8bit.sv) | 8-bit prefix carry lookahead |
| [cla_32bit.sv](rtl/cla_32bit.sv) | 32-bit block carry lookahead |
| [arithmetic_unit.sv](rtl/arithmetic_unit.sv) | Shared arithmetic and comparison |
| [logic_unit.sv](rtl/logic_unit.sv) | Bitwise operations |
| [shift_unit.sv](rtl/shift_unit.sv) | Shared barrel shifter |
| [alu_top.sv](rtl/alu_top.sv) | Top-level ALU integration |
| [tb_alu.sv](tb/tb_alu.sv) | Directed and randomized verification |

The original testbench uses VCS/Verdi FSDB dump tasks and a VCD output under sim/. Create the sim directory before running it.
