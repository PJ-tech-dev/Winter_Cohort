# ALTRION — RV32I RISC-V Processor

![Language](https://img.shields.io/badge/RTL-SystemVerilog-blue) ![Architecture](https://img.shields.io/badge/Architecture-RV32I-orange) ![Technology](https://img.shields.io/badge/Library-SAED32%20RVT-green) ![Status](https://img.shields.io/badge/Status-In%20Development-yellow)

**ALTRION Winter Cohort | Pranav J | 24EC117**

## Project Overview

Design and optimization of a high-frequency 32-bit RV32I processor using modular SystemVerilog RTL. Individual processor blocks are developed, verified and synthesized before integration. The current focus is reducing critical-path delay while evaluating power, performance and area (PPA).

## Development Progress

| Module | RTL | Verification | Synthesis |
| --- | --- | --- | --- |
| [Register File V1](Register_File_V1/) | Implemented | Verification plan documented | Completed |
| [ALU V1](ALU_V1/) | Implemented and uploaded | 1,112/1,112 tests passed | Completed |
| Instruction decoder, immediate generator, branch logic, PC and memory interfaces | Planned | Pending | Pending |
| Integrated processor | Planned | Pending | Pending |

## Register File — V1

- 32 registers × 32 bits; 5-bit register addresses.
- Two independent asynchronous read ports and one synchronous write port.
- x0 is hardwired to zero; writes to x0 are ignored.
- 31 writable registers, requiring 992 storage bits.

See [register-file RTL and documentation](Register_File_V1/).

## Arithmetic Logic Unit — V1

The ALU implements the ten RV32I arithmetic, comparison, logical and shift operations using a modular datapath, a proposed hierarchical 4-bit control encoding and a CLA-based arithmetic design.

```mermaid
flowchart TD
    A["32-bit operands A and B"] --> AR["Arithmetic unit"]
    A --> L["Logic unit"]
    A --> S["Shift unit"]
    C["4-bit ALU control"] --> AR
    C --> L
    C --> S
    C --> M["Result selection"]
    AR --> M
    L --> M
    S --> M
    M --> R["32-bit result"]
    R --> Z["Zero flag"]
```

| Control | Operation |
| --- | --- |
| 0000 | ADD |
| 0001 | SUB |
| 0010 | SLT |
| 0011 | SLTU |
| 0100 | AND |
| 0101 | OR |
| 0110 | XOR |
| 1000 | SLL |
| 1001 | SRL |
| 1010 | SRA |

**Verification:** Synopsys VCS U-2023.03; 1,112 tests passed, zero failed (reported simulation summary). This is a test pass rate, not a measured coverage percentage.

See [ALU baseline documentation](ALU_V1/README.md) and [synthesis reports](ALU_V1/reports/). The [RTL modules](ALU_V1/rtl/) and [testbench](ALU_V1/tb/) are included.

## Tools and Technology

| Tool / library | Purpose |
| --- | --- |
| Synopsys VCS | RTL simulation |
| Synopsys Design Compiler T-2022.03-SP5 | Logic synthesis and PPA analysis |
| SAED32 RVT | Standard-cell technology library |
| saed32rvt_tt0p78vn40c.db | TT corner, 0.78 V, −40°C for ALU baseline |

## Synthesis Results — V1

| Metric | Register file | ALU |
| --- | ---: | ---: |
| Reported path delay | 0.98 ns | 6.87 ns |
| Reported timing slack | +6.82 ns | +3.13 ns |
| Cell area | — | 1,601.11 µm² |
| Estimated design area | 14,961.20 library area units | 2,111.95 µm² |
| Estimated total power | 412.91 µW | 142.90 µW |
| Sequential cells | 992 | 0 |
| Combinational cells | — | 672 |
| Delay-equivalent frequency | — | 145.56 MHz |

The ALU meets its 10 ns input-to-output timing constraint, with zero reported timing or design-rule violations. Its critical path is alu_ctrl[0] to zero, through a long mapped carry chain.

These are pre-layout synthesis results, not silicon measurements. Power depends on switching activity, and the ALU's reciprocal delay is not the integrated processor's maximum clock frequency. The two blocks perform different functions and are not direct PPA competitors.

## Project Roadmap

- [x] Register file RTL and synthesis
- [x] Modular ALU RTL implementation
- [x] ALU functional verification
- [x] ALU SAED32 baseline synthesis and PPA analysis
- [x] Upload ALU RTL and testbench
- [ ] Tighten ALU timing constraints and investigate carry-chain bottleneck
- [ ] Compare proposed and conventional ALU under equivalent conditions
- [ ] Develop remaining RV32I datapath and control modules
- [ ] Processor integration and verification
- [ ] Physical design and post-layout analysis

## Development Log

| Date | Milestone |
| --- | --- |
| 8 Dec 2026 | Register File V1 and synthesis results |
| 9 Dec 2026 | ALU V1 verified and synthesized; RTL, testbench and baseline PPA reports committed |

## Author

**Pranav J**  
B.E. Electronics and Communication Engineering  
Sri Eshwar College of Engineering  
Roll No: 24EC117  
ALTRION Cohort
