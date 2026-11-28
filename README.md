# Single-cycle RISC-V processor

A single-cycle 32-bit RISC-V processor (RV32) in SystemVerilog: every instruction completes in one clock cycle. The datapath follows the classic single-cycle structure — PC, instruction memory, control unit, register file, immediate generation, ALU, data memory and a result mux.

## Design overview

- Instruction fetch: PC, `pc_plus4` and branch-target adders, PC mux.
- Control: main decoder plus ALU decoder, producing `PCSrc`, `ResultSrc`, `MemWrite`, `ALUControl`, `ALUSrc`, `ImmSrc` and `RegWrite`.
- Register file: 32 × 32-bit, with two read ports and one write port.
- ALU with zero flag for branch decisions.
- Result mux: ALU result, memory read data, or `PC+4` (for `JAL`).
- Top-level `TOP.sv` exposes the clock, reset and a 32-bit `result` output.

## Repository map

| File | Purpose |
| --- | --- |
| `TOP.sv` | Processor top-level and datapath integration |
| `PC.sv` | Program counter |
| `instrMemory.sv` | Instruction memory |
| `DataMemory.sv` | Data memory |
| `ControlUnit.sv`, `ControlUnit_main_decoder.sv` | Control unit and main decoder |
| `ALUDecoder.sv` | ALU decoder |
| `ALU.sv` | Arithmetic/logic unit |
| `RegisterFile.sv` | Register file |
| `SignExtend.sv` | Immediate extension |
| `AdderPCPlus4.sv`, `AdderPCPlus4ImmExt.sv` | PC adders |
| `Mux2to1_PC.sv`, `Mux2to1_RG_f.sv`, `Mux3to1.sv` | Datapath muxes |
| `AND.sv` | AND gate used by the control logic |
| `TOP_Tb.sv` | Testbench |
| `run.do` | Questa/ModelSim-style simulation script |

## Verification status

RTL, a testbench and a simulation script are included. No fresh simulation results or coverage measurements are supplied by this documentation; processor behaviour should be checked in simulation before reuse.
