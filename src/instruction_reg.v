module instruction_reg
(
    input clk, rst, load_enable,
    input [7:0] instruction, 
    output reg [3:0] opcode, operand
);

    always @(posedge clk) begin
        if(rst) begin
            opcode <= 4'b0000; 
            operand <= 4'b0000;
        end
        else if(load_enable) begin
            opcode <= instruction[7:4];
            operand <= instruction[3:0];
        end   
    end

endmodule