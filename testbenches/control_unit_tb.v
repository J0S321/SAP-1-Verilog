`timescale 1ns/1ps
module control_unit_tb();
    reg clk, rst;
    reg [3:0] opcode;
    wire pc_count_enable, pc_output_enable, mar_load_enable;
    wire ram_output_enable, ir_load_enable, ir_output_enable, accumulator_load_enable; 
    wire accumulator_output_enable, b_load_enable;
    wire subtractor, alu_output_enable, output_reg_load_enable; 
    wire halt; 

    control_unit uut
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

    initial begin
        clk = 0;
        forever #2 clk = ~clk;
    end

    initial begin
        $dumpfile("waveforms/control_unit_tb.vcd");
        $dumpvars(0, control_unit_tb);

        rst = 1;
        opcode = 4'b1001; //RANDOM OP
        repeat (2) @(posedge clk);
        #1;

        rst = 0; 
        opcode = 4'b0000; //LDA OP
        repeat (5) @(posedge clk);
        #1;

        opcode = 4'b0001; //ADD OP
        repeat (5) @(posedge clk);
        #1;

        opcode = 4'b0010; //SUB OP
        repeat (5) @(posedge clk);
        #1;

        opcode = 4'b1110; //REG A OUTPUT
        repeat (5) @(posedge clk);
        #1;

        opcode = 4'b1111; //HALT
        repeat (3) @(posedge clk);
        #1;

        rst = 1;
        opcode = 4'b0001;  //ADD
        repeat (5) @(posedge clk);
        #1;

        rst = 0; 
        opcode =4'b0010; //SUB
        repeat (5) @(posedge clk);
        #1;

        $finish;
        
    end
endmodule