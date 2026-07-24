# SAP-1-Computer
Building an 8-bit SAP-1 computer in Verilog to learn CPU architecture, instruction execution, control signals, and digital system integration. 

# Project Overview
This project implements a Simple-As-Possible-1 computer using Verilog. Each component is designed and tested individually before being connected into the full computer

## Progress

- [x] Accumulator
- [x] B Register
- [x] Program Counter
- [x] Memory Address Register
- [x] Instruction Register
- [ ] RAM
- [ ] ALU
- [ ] Output Register
- [ ] Control Unit
- [ ] Top-Level Integration

# Project Structure
- `src/` - Verilog Modules
- `testbenches/` - Testbench files 
- `images/` - Waveform screenshots
- `program/` - machine-code programs
- `waveforms/` - Generated VCD and simulation files 

## Modules

### Accumulator
The accumulator is an 8-bit register that stores the main value that is currently being processed by the SAP-1 computer. It's also known as register A. It receives data from the system bus and later provides data to the ALU and other components. 

#### Ports

- `clk` - Updates the accumulator on the rising clock edge. 
- `rst` - Clears the accumulator to zeros. 
- `load_enable` - Allows the accumulator to load data. 
- `data[7:0]` - Input data from the system bus. 
- `out[7:0]` - Value currently stored in the accumulator. 

#### Testbench

The testbench verifies that the accumulator can: 

- Clear to `00` when reset is asserted. 
- Load `FF` when `load_enable` is active. 
- Hold its previous value when loading is disabled. 
- Clears again after another reset. 

#### Waveform 
![Accumulator Waveform](images/Accumulator_waveform.png)


### B Register
The B Register is structurally identical to the accumulator because they are both 8-bit registers, updated on the positive clock edge. 

However, their roles are going to be different in SAP-1. The B Register temporarily stores the second operand used by the ALU during adding and subtracting. Unlike the A register, it doesn't store the ALU result 

Since both modules require the same basic register behavior, I reused the accumulator logic for  this module. 

#### Testbench

Although the module logic is the same as the accumulator, I used different test values in the testbench. 

The testbench verifies that: 

- `data` begins at `00` instead of an unknown value. 
- Reset clears `out` to `00`.
- The register loads `F0` when `load_enable` is active. 
- The register holds it previous value when `load_enable` is disabled, even when the `data` is changed. 
- Reset clears the register one more time at the end. 

#### Waveform 
![B Register](images/B_register_waveform.png)


### Program Counter
The program counter is a 4-bit counter that stores the address of the next instruction to be fetched in memory. It can also represent the 16 memory addresses used by the SAP-1, since it ranges from `0000` to `1111`. 

The counter updates on the positive edge of the clock when `count_enable` is asserted. It also uses a synchronous reset to return the count back to zero. 

#### Ports
`clk` - Controls when the program counter updates. 
`rst` - Resets the counter to `0000`.
`count_enable` - Allows the program counter to increment on a positive clock edge. 
`out` - Displays the current 4-bit memory address stored by the program counter 

#### Testbench

The testbench verifies that: 

- `out` becomes `0000` when `rst` is asserted. 
- The program counter increments on each positive clock edge while `count_enable` is asserted. 
- The counter resets back to `0000` at the end of the simulation

#### Waveform
![Program Counter](images/Program_Counter_waveform.png)


### Memory Address Register
The Memory Address Register or MAR for short, is a 4-bit register that stores the address of the memory location that is currently being accessed. Since it is 4 bits wide it can hold 16 different memory address starting from `0000` to `1111`.

The MAR updates on the postive edge of the clock when `load_enable` is asserted. It also has an asynchronous reset that clears the stored address back to `0000`.

#### Ports

`clk` - controls when the Memory Address Register gets updated
`rst` - Resets the stored address back to `0000`.
`load_enable` - allows the MAR to store the value currently on `address`. 
`address` - The incoming 4-bit memory address. 
`out` - Displays the address currently stored in the MAR. 

#### Testbench

The testbench verifies that: 

- When `rst` is asserted `out` becomes `0000`
- when `load_enable` is asserted, the value on `address` is stored in the MAR on the next postive clock edge
- When `load_enable` isn't asserted the MAR holds its previous value even if the `address` changed. 
- Reset clears the stored address back to `0000` at the end. 

#### Waveform 
![Memory Address](images/Memory_address_waveform.png)


### Instruction Register 
The instruction register takes an 8-bit instruction and separates it into two 4-bit sections. Bits `[7:4]` contain the opcode, and bits `[3:0]` contain the operand. 

The opcode tells the control unit which operation to perform like `LDA`, `ADD`, `SUB`, `OUT`, or `HLT`. The operand usually represents a memory address used by the instruction. 

The register updates on the positive edge of the clock when `load_enable` is asserted; it also has a asynchrous rest taht just clears both outputs to `0000`.

#### Ports
`clk` - Controls when the Instruction Register updates.
`rst` - Synchronously resets both of the 4-bit outputs back to `0000`.
`load_enable` - Allows the register to load and store the incoming instruction.
`instruction` - The incoming 8-bit instruction. 
`opcode` - Stores bits `[7:4]`, which identify the operation that has to be executed. 
`operand` - Stores bits `[3:0]`, which usually go to a RAM address. 

#### Testbench

The testbench verifies that: 

- When `rst` is asserted, both `opcode` and `operand` become `0000`. 
- When `load_enable` is asserted, the `instruction` is correctly separated into its `opcode` and `operand` location.
- When `load_enable` is not asserted, the register holds it previous values even if the instruction has changed. 
- The outputs reset back to `0000` at the end of the simulation. 

#### Waveform
![Instruction Register](images/Instruction_register_waveform.png)

### RAM 
RAM stands for Random Access Memory. This module contains 16 memory locations with each location storing an 8-bit value. A 4-bit address selects which memory location is being accessed. 

The RAM uses asynchronous reading and synchronous writing. Since `out` isn't in the always block, it will immediately display the value that is stored at the memory address. 

When `write_enable` is asserted, the current `data_in` value overwrites the selected address on the next positive clock edge. `out` continues to display the previous value stored at that address. 

####  Ports
`clk` - Controls when data can be written into the memory array. 
`write_enable` - When asserted. allows `data_in` to be written to the selected address on the next positive clock edge
`address` - 4-bit value that selects one of the 16 memory locations to read from or write to. 
`data_in` - The 8-bit value that will be written into memory. 
`out` - Displays the 8-bit value currently stored at the selected address. 

# Testbench 

The testbench verifies that: 

- When `write_enable` is not asserted, the selected memory value can still be read without being changed. 
- When `write_enable` is , the original value remains visible until the next positive clock edge.
- After the positive clock edge, the newly written value appears at `out`. 
- An uninitialized memory location displays an unknown value of (`xx`) in the simulation.  

#### Waveform
![RAM](images/Ram_waveform.png)