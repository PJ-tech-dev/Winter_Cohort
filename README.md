# 32 × 32 RISC-V Register File

![Language](https://img.shields.io/badge/RTL-SystemVerilog-blue) ![Architecture](https://img.shields.io/badge/Architecture-RV32I-orange) ![Technology](https://img.shields.io/badge/Library-SAED32%20RVT-green) ![Status](https://img.shields.io/badge/Synthesis-Completed-brightgreen)

**ALTRION Cohort | Version 1.0**

## Overview

This project implements a 32-bit, 32-register register file in SystemVerilog for an RV32I RISC-V processor. It supports two independent asynchronous read ports and one synchronous write port, allowing two source operands to be read while a destination register is written on a rising clock edge.

The design is developed from scratch as part of the ALTRION Cohort, with an emphasis on RTL design, functional verification, logic synthesis and analysis of power, performance and area (PPA).

## Design Specifications

| Parameter | Specification |
| --- | --- |
| Architecture | RISC-V RV32I |
| Number of registers | 32 |
| Register width | 32 bits |
| Address width | 5 bits |
| Read ports | 2, asynchronous |
| Write ports | 1, synchronous |
| Write trigger | Rising clock edge |
| Zero register | `x0`, hardwired to zero |
| Writable registers | `x1`–`x31` |
| Required storage | 992 bits (31 × 32) |
| HDL | SystemVerilog |

## Architecture

```mermaid
flowchart LR
    CLK[Clock] --> RF
    WE[Write enable] --> RF
    WA[Write address - 5 bits] --> RF
    WD[Write data - 32 bits] --> RF
    RA1[Read address 1 - 5 bits] --> RF
    RA2[Read address 2 - 5 bits] --> RF
    RF[Register File\n32 x 32 bits\nx0 = 0] --> RD1[Read data 1 - 32 bits]
    RF --> RD2[Read data 2 - 32 bits]
```

### Functional Operation

- **Write:** When write enable is asserted, data is stored in the selected writable register on the rising edge of the clock.
- **Read:** Both read ports independently return the data corresponding to their selected register addresses without waiting for a clock edge.
- **Zero register:** Reading `x0` always returns zero. Writes targeting `x0` are ignored.
- **Storage optimization:** Only 31 registers require writable storage, resulting in 992 storage bits instead of 1,024.

## Tools and Technology

| Tool / library | Purpose |
| --- | --- |
| Synopsys VCS | RTL simulation and functional verification |
| Synopsys Design Compiler | Logic synthesis and PPA analysis |
| SAED32 RVT | Standard-cell technology library |
| `saed32rvt_tt0p78vn40c.db` | Synthesis target library (TT corner) |

## Design Flow

```mermaid
flowchart TD
    A[SystemVerilog RTL Design] --> B[Functional Verification - VCS]
    B --> C[Technology Library Setup]
    C --> D[Timing Constraints]
    D --> E[Logic Synthesis - Design Compiler]
    E --> F[Timing, Area and Power Analysis]
    F --> G[Future: Physical Design]
```

## Synthesis Results — Version 1

The following figures are from the initial Synopsys Design Compiler synthesis run using the SAED32 RVT standard-cell library.

| Metric | Reported result |
| --- | ---: |
| Sequential cells | 992 |
| Design area | 14,961.20 library area units |
| Reported timing path delay | 0.98 ns |
| Reported timing slack | +6.82 ns |
| Reported power | 412.91 µW |

The positive reported slack indicates that the reported timing path meets its applied constraint. The sequential-cell count is consistent with the 992 writable storage bits in the design.

These are synthesis-stage results, not post-layout or silicon measurements. Power depends on the operating conditions and switching activity assumptions. The timing path delay alone does not establish the maximum operating frequency of the complete processor.

## Verification Plan

The following functional cases should be covered in the testbench:

- Write and read back data from writable registers.
- Read two different registers simultaneously.
- Verify that a write to `x0` has no effect.
- Verify that both read ports return zero when addressing `x0`.
- Verify that disabling write enable preserves previously written data.
- Check boundary addresses `x1` and `x31`.
- Check read behavior during a write to the same address.

## Project Files

| File | Description |
| --- | --- |
| `regfile.sv` | SystemVerilog register-file RTL |
| `README.md` | Architecture, specifications, design flow and results |

The testbench, synthesis scripts, reports and generated netlist can be added to the repository as they are organized for publication.

## Future Work

- Complete and document functional verification results.
- Explore timing, area and power optimization techniques.
- Perform physical design and post-layout timing analysis.
- Integrate the register file into a complete single-cycle RV32I processor.
- Compare PPA results across subsequent design versions.

## Author

**Pranav J**  
B.E. Electronics and Communication Engineering  
Sri Eshwar College of Engineering  
Roll No: 24EC117  
ALTRION Cohort
