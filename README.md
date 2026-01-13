## Project Overview

This project implements a **single-cycle MIPS processor**, a **fully functional processor** capable of executing a sequence of instructions using **Logisim**.

Each instruction is completed in **one clock cycle**, including instruction fetch, decode, execution, memory access, and write-back.

---

## Architecture Highlights

- Single-cycle datapath design
- 32-bit MIPS instruction format
- Synchronous register file
- Branch resolution within a single clock cycle
- Sign-extended immediate values
- No branch delay slots

---

## Supported Instructions

### R-Type Instructions
- `add`
- `sub`
- `and`
- `or`
- `slt`

### I-Type Instructions
- `addi`
- `subi`
- `andi`
- `ori`
- `slti`
- `beq`
- `lw`
- `sw`

---

## Major Components

### Program Counter (PC)
- 32-bit register holding the current instruction address
- Updated every clock cycle
- Supports sequential execution and branching

### Instruction Memory (IM)
- Logisim RAM configured as read-only
- Addressed by the Program Counter
- Stores program machine code (`.hex` files)

### Data Memory (DM)
- Logisim RAM for `lw` and `sw` instructions
- Address calculated by the ALU
- Controlled by `MemRead` and `MemWrite` signals

### Control Unit
Generates all control signals required to drive the datapath:
- `RegDst`
- `ALUSrc`
- `RegWrite`
- `Branch`
- `ALUOp`
- `MemRead`
- `MemWrite`
- `MemtoReg`

### Writeback MUX (MemtoReg)
- Selects the data written back to the register file
- Chooses between:
  - ALU result (R-type, addi)
  - Data Memory output (`lw`)

---

## File Organization
```
├── B23CS1093_main.circ          # Complete processor datapath
├── B23CS1093_Register_File.circ # Register file + control unit
├── B23CS1093_ALU.circ           # ALU + ALU control
├── test_programs/
│   ├── test1.hex
│   ├── test2.hex
│   └── test3.hex
└── README.md
```
---

## Test Programs

### Test Program 1: Arithmetic and Memory Operations
- Tests `add`, `sub`, `addi`, `lw`, `sw`
- Verifies ALU operations and memory write-back

### Test Program 2: Branch and Logical Operations
- Tests `beq`, `and`, `or`, `slt`
- Validates PC update logic and branch behavior

### Test Program 3: Complex Memory Addressing
- Uses base + offset addressing
- Verifies correct ALU address calculation and memory access

All test programs produce the expected register and memory values.

---

## How to Run the Project

1. Open **Logisim**
2. Load `B23CS1093_main.circ`
3. Load a program `.hex` file into the Instruction Memory  
   - Ensure the first line of the file is:
     ```
     v2.0 raw
     ```
4. Toggle the clock to execute instructions step-by-step
5. Observe register file contents, data memory, and PC updates

---

## Key Takeaways

- The Program Counter governs instruction sequencing
- Memory instructions require specialized datapath extensions
- Control unit complexity increases with instruction support
- Comprehensive testing is essential for datapath validation

---

## Conclusion

This project successfully extends a basic MIPS datapath into a **complete single-cycle processor** supporting arithmetic, logical, memory, and branch instructions. The design adheres closely to classical MIPS architecture principles and has been thoroughly verified using diverse test programs.

---
