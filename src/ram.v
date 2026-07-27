module ram
(
    input clk, write_enable,
    input [3:0] address, 
    input [7:0] data_in,
    output [7:0] out
);
    reg [7:0] memory [0:15];

    initial begin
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
    end
    always@(posedge clk) begin
        if(write_enable)
            memory[address] <= data_in;
    end

    assign out = memory[address]; 
 

endmodule