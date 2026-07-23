# SAP-1-Computer
Building an 8-bit SAP-1 computer in Verilog to learn CPU architecture, instruction execution, control signals, and digital system integration. 

# Project Overview
This project implements a Simple-As-Possible-1 computer using Verilog. Each component is designed and tested individually before being connected into the full computer

## Progress

- [x] Accumulator
- [ ] B Register
- [ ] Program Counter
- [ ] Memory Address Register
- [ ] Instruction Register
- [ ] RAM
- [ ] ALU
- [ ] Output Register
- [ ] Control Unit
- [ ] Top-Level Integration

# Project Structure
- `src/` - Verilog Modules
- `testbenches/` - Testbench files 
- `images/` - Waveform screenshots
- `program/` - SAP-` machine-code programs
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
