# RV32I 32 x 32 Register File — Version 1

Baseline SystemVerilog register file for the ALTRION Winter Cohort project.

## Architecture

- 32 architectural registers, 32 bits each; x0 is hardwired to zero.
- 31 writable registers (992 data storage bits).
- Two asynchronous read ports and one rising-edge synchronous write port.
- Writes to x0 are ignored. No reset is implemented for x1–x31.

## Synthesis

Synopsys Design Compiler T-2022.03-SP5, SAED32 RVT, TT library (0.78 V, -40 C per corner name).
The baseline uses a 10 ns clock period (100 MHz), 1 ns input and output delays, and 0.2 ns clock uncertainty.

| Metric | Reported result |
| --- | ---: |
| Sequential cells | 992 |
| Combinational cells | 2726 |
| Leaf cells (QoR) | 3718 |
| Cell area (library units) | 14961.203229 |
| Critical path delay | 0.98 ns |
| Critical path slack | +6.82 ns |
| Setup violating paths | 0 |
| Estimated total power | 412.9125 uW |

The reported critical path is from rs2[2] to rd2[1]. Power uses low-effort propagated switching activity. These are pre-layout synthesis estimates, not silicon measurements or verified maximum frequency. The area report lists 4710 total cells while QoR lists 3718 leaf cells; this discrepancy is not resolved. Functional verification and post-layout sign-off are pending.

## Files

- `rtl/regfile.sv`: baseline RTL from the project discussion.
- `reports/`: four synthesis reports from the baseline run. Local library directory and host identifiers have been removed for publication; metrics are unchanged.

No proprietary technology libraries, licenses, or mapped netlists are included.
