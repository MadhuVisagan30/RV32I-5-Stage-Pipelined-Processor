# RV32I Five-Stage Pipelined RISC-V Processor

A five-stage pipelined RISC-V processor implemented in Verilog, with datapath, control, pipeline registers, forwarding, hazard handling, and instruction-level simulation tests.

## Pipeline architecture

![Five-stage RISC-V pipeline architecture](assets/riscv_pipeline_architecture.png)

The diagram summarizes the IF, ID, EX, MEM, and WB stages, the pipeline-register boundaries, and the shared hazard/forwarding logic. It is a conceptual view of the submitted RTL.

## Architecture

1. IF — Instruction Fetch
2. ID — Instruction Decode / Register Read
3. EX — Execute
4. MEM — Memory Access
5. WB — Write Back

## Implemented blocks

- Processor top-level and datapath
- ALU, main decoder, and ALU decoder
- Register file and immediate extension
- Instruction and data memories
- IF/ID, ID/EX, EX/MEM, and MEM/WB pipeline registers
- Hazard detection and forwarding logic
- Branching and jump handling
- Byte, halfword, and word load/store operations

## Instruction verification

The submitted ModelSim transcript reports 38 instruction checks passing, covering:

- Immediate arithmetic/logical instructions
- Register-register arithmetic/logical instructions
- `LUI` and `AUIPC`
- `LB`, `LH`, `LW`, `LBU`, `LHU`
- `SB`, `SH`, `SW`
- `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`
- `JAL`, `JALR`

The transcript reports zero faulty instructions and ends with `No errors encountered, congratulations!`.

## FPGA synthesis status

- Tool: Intel Quartus Prime 20.1.1 Lite
- Target: Cyclone IV E `EP4CE22F17C6`
- Analysis & Synthesis: Successful
- Reported resources: 2,103 logic elements, 588 registers, and 4,096 memory bits
- The submitted fitter report is marked failed because the design's exposed top-level pin requirement exceeds the available pins on the selected device.

This project is therefore documented as simulation-verified and successfully synthesized, not as a successful FPGA fit or physical-board demonstration.

## Repository layout

- `code/` — Verilog RTL, instruction test program, and memory image
- `Testbench/tb.v` — simulation testbench
- `Verification/msim_transcript` — submitted ModelSim transcript
- `assets/architecture.pdf` — supplied architecture document
- `output_files/` — selected Quartus reports
- `pl_riscv_cpu.qpf`, `pl_riscv_cpu.qsf` — Quartus project files

## Running

Open `pl_riscv_cpu.qpf` in Quartus Prime to inspect the project. For simulation, compile the Verilog files under `code/` together with `Testbench/tb.v` in ModelSim/Questa. The instruction test source and corresponding memory image are provided in `code/`.

> No physical FPGA-board testing is claimed for this project.
