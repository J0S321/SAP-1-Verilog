module instruction_reg_tb(); 
    reg clk, rst, load_enable;
    reg [7:0] instruction;
    wire [3:0] opcode, operand; 

    instruction_reg uut
    (
        .clk(clk),
        .rst(rst),
        .load_enable(load_enable),
        .instruction(instruction),
        .opcode(opcode),
        .operand(operand)
    );

    initial begin
        clk = 0; 
        forever #5 clk = ~clk; 
    end

    initial begin
        $dumpfile("waveforms/instruction_reg_tb.vcd");
        $dumpvars(0, instruction_reg_tb);

        rst = 1; 
        load_enable = 0;
        instruction = 8'b11000000;
        #10; 

        rst = 0; 
        load_enable = 1; 
        #10; 

        instruction = 8'b00111100; 
        #10; 

        instruction = 8'b10101010;
        #10;

        load_enable = 0; 
        instruction = 8'b11111111;
        #10; 

        rst = 1;
        #10; 

        $finish;
    end



endmodule