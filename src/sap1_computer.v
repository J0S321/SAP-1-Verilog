module sap1_computer
(
    input clk, rst,
    output [7:0] output_value,
    output halt
); 
    //BUS
    wire[7:0] bus; 

    //OPCODE / OPERAND
    wire [3:0] opcode; 
    wire [3:0] operand;
    //OPCODE / OPERAND

    //CONTROL UNIT
    wire pc_count_enable, pc_output_enable, mar_load_enable;
    wire ram_output_enable, ir_load_enable, ir_output_enable, accumulator_load_enable; 
    wire accumulator_output_enable, b_load_enable; 
    wire subtractor, alu_output_enable, output_reg_load_enable;
    
    control_unit control_unit_inst
    (
        .clk(clk),
        .rst(rst),
        .opcode(opcode),
        .pc_count_enable(pc_count_enable),
        .pc_output_enable(pc_output_enable),
        .mar_load_enable(mar_load_enable),
        .ram_output_enable(ram_output_enable),
        .ir_load_enable(ir_load_enable),
        .ir_output_enable(ir_output_enable),
        .accumulator_load_enable(accumulator_load_enable),
        .accumulator_output_enable(accumulator_output_enable),
        .b_load_enable(b_load_enable),
        .subtractor(subtractor),
        .alu_output_enable(alu_output_enable),
        .output_reg_load_enable(output_reg_load_enable),
        .halt(halt)
    );
    //CONTROL UNIT

    //PROGRAM COUNTER
    wire [3:0] pc_output; 
    program_counter pc_inst
    (
        .clk(clk),
        .rst(rst),
        .count_enable(pc_count_enable),
        .out(pc_output)
    );
    //PROGRAM COUNTER

    //MAR
    wire [3:0] mar_output;
    memory_address_reg mar_inst
    (
        .clk(clk),
        .rst(rst),
        .load_enable(mar_load_enable),
        .address(bus[3:0]),
        .out(mar_output)
    );
    //MAR

    //RAM
    wire[7:0] ram_output;
    ram ram_st
    (
        .clk(clk),
        .write_enable(1'b0),
        .address(mar_output),
        .data_in(8'b0),
        .out(ram_output)
    );  
    //RAM

    //INSTURCTION REGISTER
    instruction_reg ir_inst
    (
        .clk(clk),
        .rst(rst),
        .load_enable(ir_load_enable),
        .instruction(bus),
        .opcode(opcode),
        .operand(operand)
    );
    //INSTRUCTION REGISTER

    //REGISTER A
    wire[7:0] regA_out;
    accumulator regA_inst
    (
        .clk(clk),
        .rst(rst),
        .load_enable(accumulator_load_enable),
        .data(bus),
        .out(regA_out)
    );
    //REGISTER A

    //REGISTER B
    wire[7:0] regB_out;
    b_register regB_inst
    (
        .clk(clk),
        .rst(rst),
        .load_enable(b_load_enable),
        .data(bus),
        .out(regB_out)
    );
    //REGISTER B

    //ALU
    wire[7:0] alu_result;
    wire carry_bit, zero_bit;
    alu alu_inst
    (
        .a(regA_out),
        .b(regB_out),
        .subtractor(subtractor),
        .result(alu_result),
        .carry_bit(carry_bit),
        .zero_bit(zero_bit)
    );
    //ALU

    //OUTPUT REGISTER 
    wire[7:0] output_reg_out;
    output_reg output_reg_inst
    (
        .clk(clk),
        .rst(rst),
        .load_enable(output_reg_load_enable),
        .data(bus),
        .out(output_reg_out)
    );
    //OUTPUT REGISTER

    assign bus = pc_output_enable ? {4'b0000, pc_output} : 
                ram_output_enable ? ram_output : 
                ir_output_enable ? {4'b0000, operand} : 
                accumulator_output_enable ? regA_out : 
                alu_output_enable ? alu_result : 8'b0; 

    assign output_value = output_reg_out; 

endmodule