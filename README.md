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
- [x] RAM
- [x] ALU
- [x] Output Register
- [x] Control Unit
- [x] Top-Level Integration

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

#### Testbench 

The testbench verifies that: 

- When `write_enable` is not asserted, the selected memory value can still be read without being changed. 
- When `write_enable` is , the original value remains visible until the next positive clock edge.
- After the positive clock edge, the newly written value appears at `out`. 
- An uninitialized memory location displays an unknown value of (`xx`) in the simulation.  

#### Waveform
![RAM](images/Ram_waveform.png)

### ALU
ALU stands for Arithmetic Logic Unit. It is responsible for performing arithmetic and logic operations inside a computer. This SAP-1 only performs addition and subtraction on two 8-bit values. 

The `subtractor` control signal selects whether the module will perform addition or subtraction. Subtraction is implemented by using two's-complement: 

`A - B = A + (~B) + 1`

When `subtractor` is asserted, every bit of `b` is inverted and `1` is added through the first full adder's carry input. 

The ALU is built using eight full adders connected in a ripple-carry structure. Each full adder passes the carry output into the carry input of the next full adder. 

#### Ports
`a` and `b` - The two 8-bit values used in the operation.
`subtractor` - Select the operation. When it's `0`, the ALU performs addition. When it is asserted, then the ALU performs subtraction.
`results` - The 8-bit result of the selected operation.
`carry_bit` - The final carry output from the most significant full adder. During subtraction, a value of `1` generally means there was no borrowing that happened, while a `0` means a borrow occurred.
`zero_bit` - Asserted when the entire result is equal to zero. 

#### Testbench

The testbench verifies that: 

- The ALU can correctly add two 8-bit values.
- The ALU can correctly subtract two 8-bit values. 
- The `carry_bit` and `zero_bit` flags respond correctly. 
- Subtracting a larger value from a smaller produces the correct 8-bit two's-complement result. 

#### Waveform
![ALU](images/Alu_waveform.png)

### Output Register
The output register takes an 8-bit value from the bus and stores it when `load_enable` is asserted during the positive edge of the clock. The stored value is then sent through `out` to the binary display 

#### Ports
`clk` - Controls when the output register updates.
`rst` - Clears the stored output to `00000000` on the next positive clock edge. 
`load_enable` - When asserted, allows the register to store the value from `data` on the next positive clock edge. 
`data` - 8-bit values coming from the system bus. 
`out` - The stored 8-bit value sent to the binary display. 

#### Testbench

The testbench verifies that:

- When `rst` is asserted, `out` becomes zero on the next positive clock edge. 
- When `load_enable` is asserted, the register stores the value from `data`. 
- When `load_enable` is not asserted the register holds its previous value. 
- The register can be reset again after storing multiple values. 

#### Waveform
![Output Register](images/Output_register_waveform.png)

### Control Unit. 
This was a really interesting and fun module to create because it felt like building with LEGO blocks and figuring out which control signals need to be enabled during each clock step. 

The control unit coordinates the SAP-1 computer by generating the signals that control when register load values, when components output values onto the bus, when the program counter increments, and whether the ALU performs addition or subtraction.

It divides each instruction into multiple microsteps since the entire instruction cannot be executed during a single clock cycle. 

#### Ports
`clk` - Controls when the microstep counter increments. 
`rst` - Resets the microstep counter and clears all the control outputs. 
`opcode` - The 4-bit instruction opcode that is used to determine which execution step should happen. 
`pc_count_enable` - Allows the Program Counter to increment. 
`pc_output_enable` - Allows the Program Counter to place its current address onto the bus. 
`ram_output_enable` - Allows the RAM to place the value from the selected memory address onto the bus. 
`ir_output_enable` - Allows the operand from the Instruction Register to be placed onto the bus.
`accumulator_output_enable` - Allows the ALU result onto the bus.
`mar_load_enable` - Allows the Memory Address Register to load an address from the bus.
`ir_load_enable` - Allows the Instruction Register to load an instruction from the bus. 
`accumulator_load_enable` - Allows Register A to load a value from the bus. 
`b_load_enable` - Allows Register B to load a value from the bus.
`subtractor` - Selects subtraction mode in the ALU.
`output_reg_load_enable` - Allows the Output Register to load a value from the bus.
`halt` - Stops the control unit from continuing until `rst` is asserted. 

#### Instruction Steps

All instructions begin with the same two fetch steps: 

- The Program Counter places the current instruction address onto the bus, and the MAR loads it. 
- RAM outputs the instruction stored at the MAR address onto the bus. The Instruction Register loads it, and the Program Counter increments and points to the next instruction. 

The remaining steps depend on the opcode:
- `LDA` loads a value from RAM and puts it on the bus, so Register A loads it.
- `ADD` loads a value from RAM and puts it on the bus. Register B then loads that value. ALU does the calculation and outputs it onto the bus, then Register A loads it. 
- `SUB` loads a value from RAM and puts it on the bus. Register B loads that value. ALU does the computation and outputs the result onto the bus, then Register A saves that value from the bus. 
- `OUT` loads Register A value onto the bus and then Output Register saves that value. 
- `HLT` asserts the halt signal and prevents the microsteps from increasing until reset. 

#### Testbench

The testbench verifies that: 

- Reset returns the control unit to the first microstep and clears the control signal.
- Every instruction begins with the correct fetch-cycle. 
- `LDA`, `ADD`, and `SUB` transfer the operand address from the Instruction Register into the MAR. 
- `LDA` enables RAM output and Register A loading. 
- `ADD` and `SUB` enable RAM output and Register B loading. 
- `ADD` enables the ALU output and loads the result into Register A. 
- `SUB` enables subtraction, enables the ALU output, and loads the result into Register A. 
- `OUT` enables Register A output and loads the value into the Output Register. 
- `HLT` asserts the halt signal and prevents the microstep counter from advancing until `rst` is asserted. 

#### Waveform
![Control Unit](images/Control_unit_waveform.png)

### SAP 1 Computer
This was an extremely fun project, and it taught me a lot about CPU architecture and how individual components combine to create a complete system. 

The top-level module connects all of the SAP-1 components through a shared 8-bit bus. Together, the modules can load values from RAM into Register A, add and subtract values, transfer the result into the Output Register, and halt this computer. 

#### Ports
`clk` - Synchronizes the modules and controls when registers and the control-unit microstep update. 
`rst` - Resets the Program Counter, registers, Output Register, and Control Unit to their initial states. 
`output_value` - Displays the value currently stored in the Output Register.
`halt` - Indicates that the computer has executed the `HLT` instruction and has stopped

#### Testbench

The testbench verifies that: 

- The complete SAP-1 computer executes a program stored in RAM.
- Reset returns the Program Counter, registers, Output Register, and Control Unit to their initial states. 
- `LDA` correctly loads a value from RAM into Register A. 
- `ADD` correctly adds a RAM value to Register A. 
- `SUB` correctly subtracts a RA value from Register A. 
- `OUT` Transfers the values from Register A into the output Register. 
- `HLT` stops the Control Unit from continuing. 
- After reset, the Program Counter returns to address `0`, causing the program to execute again. 

The following program was stored in RAM:

    ```verilog
        memory[0] = 8'b0000_1010; // LDA address 10
        memory[1] = 8'b0001_1011; // ADD address 11
        memory[2] = 8'b0010_1100; // SUB address 12
        memory[3] = 8'b1110_0000; // OUT
        memory[4] = 8'b1111_0000; // HLT
        memory[5] = 8'b0001_1100; // ADD address 12
        memory[6] = 8'b1110_0000; // OUT
        memory[7] = 8'b1010_1010; // NOTHING
        memory[8] = 8'b0000_0110; // LDA 6
        memory[9] = 8'b0011_0011; // NOTHING
        memory[10] = 8'b0000_0101; // data value 5
        memory[11] = 8'b0000_0011; // data value 3
        memory[12] = 8'b0000_0001; // data value 1
        memory[13] = 8'b0000_0010; // LDA 2
        memory[14] = 8'b1111_0000; //HALT
    ```
Since the program HLT at line 5, it stopped advancing. Then rst was asserted, and PC went back to 0 thus repeating the program

#### Waveform
![Sap1 Computer](images/Sap1_computer_waveform.png)
