🚀 5-Stage Pipelined RV32I RISC-V Processor

A synthesizable 32-bit 5-stage pipelined RISC-V (RV32I) processor written in Verilog HDL. The processor improves instruction throughput by overlapping instruction execution using a classic pipeline architecture while implementing data forwarding, hazard detection, pipeline stalling, and flushing to ensure correct execution.

---

✨ Features

- ✅ Implements the complete RV32I Base Integer Instruction Set
- ✅ Five-stage pipeline architecture
- ✅ Harvard architecture with separate instruction and data memories
- ✅ Hazard Detection Unit
- ✅ Data Forwarding Unit
- ✅ Pipeline Stall Logic
- ✅ Pipeline Flush Logic
- ✅ Branch and Jump Support
- ✅ Immediate Generator
- ✅ ALU Control Unit
- ✅ Register File with two read ports and one write port
- ✅ Synthesizable Verilog design
- ✅ Simulated using Icarus Verilog and GTKWave
- ✅ FPGA compatible

---

📖 Pipeline Architecture

The processor follows the standard five-stage RISC-V pipeline.

Instruction Memory
        │
        ▼
+----------------+
| IF  | Fetch    |
+----------------+
        │
        ▼
+----------------+
| ID  | Decode   |
+----------------+
        │
        ▼
+----------------+
| EX  | Execute  |
+----------------+
        │
        ▼
+----------------+
| MEM | Memory   |
+----------------+
        │
        ▼
+----------------+
| WB  | WriteBack|
+----------------+

Pipeline registers separate every stage.

IF/ID
ID/EX
EX/MEM
MEM/WB

---

⚙️ Pipeline Stages

1️⃣ Instruction Fetch (IF)

Responsibilities

- Program Counter generation
- Instruction fetch
- PC + 4 calculation
- Branch target selection
- Jump target selection

Outputs

- Instruction
- Current PC
- PC + 4

---

2️⃣ Instruction Decode (ID)

Responsibilities

- Instruction decoding
- Register file read
- Immediate generation
- Main Control Unit
- Hazard detection
- Branch operand preparation

Outputs

- Register operands
- Control signals
- Immediate value

---

3️⃣ Execute (EX)

Responsibilities

- ALU operations
- Branch comparison
- Address calculation
- Forwarding selection
- Branch target computation

Supported ALU Operations

- ADD
- SUB
- AND
- OR
- XOR
- SLL
- SRL
- SRA
- SLT
- SLTU

---

4️⃣ Memory Stage (MEM)

Responsibilities

- Load operations
- Store operations
- Memory interface
- Branch decision propagation

Supported

- LB
- LH
- LW
- LBU
- LHU
- SB
- SH
- SW

---

5️⃣ Write Back (WB)

Writes results back into the register file.

Possible write-back sources

- ALU Result
- Data Memory
- PC + 4
- Immediate (LUI)

---

📚 Supported Instructions

R-Type

- ADD
- SUB
- SLL
- SLT
- SLTU
- XOR
- SRL
- SRA
- OR
- AND

---

I-Type

- ADDI
- SLTI
- SLTIU
- XORI
- ORI
- ANDI
- SLLI
- SRLI
- SRAI
- LB
- LH
- LW
- LBU
- LHU
- JALR

---

S-Type

- SB
- SH
- SW

---

B-Type

- BEQ
- BNE
- BLT
- BGE
- BLTU
- BGEU

---

U-Type

- LUI
- AUIPC

---

J-Type

- JAL

---

🔀 Hazard Handling

Data Hazards

Resolved using a dedicated Forwarding Unit.

Forwarding paths include:

- EX/MEM → EX
- MEM/WB → EX

This minimizes unnecessary stalls by forwarding results directly to dependent instructions.

---

Load-Use Hazard

If an instruction immediately depends on a value being loaded from memory:

- PC is stalled
- IF/ID register is stalled
- ID/EX control signals are cleared (bubble insertion)

Execution resumes once the data becomes available.

---

Control Hazards

Branches and jumps are resolved in the Execute stage.

When a branch is taken or a jump occurs:

- Incorrectly fetched instructions are flushed.
- The PC is updated with the correct target address.

---

🛠 Major Modules

- Program Counter
- Instruction Memory
- IF/ID Pipeline Register
- Control Unit
- Register File
- Immediate Generator
- Hazard Detection Unit
- ID/EX Pipeline Register
- ALU Control
- ALU
- Forwarding Unit
- Branch Comparator
- EX/MEM Pipeline Register
- Data Memory
- MEM/WB Pipeline Register
- Write Back Multiplexer

---

📂 Project Structure

PipelineTop.v
│
├── IFU.v
├── DU.v
├── EU.v
├── MU.v
│
├── ProgramCounter.v
├── InstructionMemory.v
├── RegisterFile.v
├── ImmediateGenerator.v
├── ControlUnit.v
├── ALU.v
├── ALUControl.v
├── ForwardingUnit.v
├── HazardDetectionUnit.v
├── DataMemory.v
│
└── Testbench.v

---

🧪 Verification

The processor was verified using directed assembly test programs covering:

- Arithmetic operations
- Logical operations
- Shift instructions
- Immediate instructions
- Memory load/store
- Branch instructions
- Jump instructions
- Forwarding scenarios
- Load-use hazards
- Branch flushing
- Consecutive dependent instructions

Waveforms were analyzed using GTKWave to verify pipeline timing, forwarding paths, stalls, and flush behavior.

---

📊 Performance

Compared to a single-cycle processor, the pipelined implementation significantly improves throughput by allowing multiple instructions to execute simultaneously in different stages of the pipeline. Although hazards introduce occasional stalls, forwarding and hazard detection greatly reduce performance penalties while maintaining correct execution.

---

🔧 Development Tools

- Verilog HDL
- Icarus Verilog
- GTKWave
- Vivado (FPGA synthesis and implementation)
- Git & GitHub

---

🚀 Future Improvements

- RV32M Extension (Multiply/Divide)
- Branch Prediction
- Dynamic Branch Target Buffer (BTB)
- Instruction Cache
- Data Cache
- AXI Bus Interface
- CSR Support
- Exception and Interrupt Handling
- Pipeline performance counters

---

📜 License

This project is intended for educational and learning purposes. Feel free to fork, study, and extend the design while giving appropriate credit.