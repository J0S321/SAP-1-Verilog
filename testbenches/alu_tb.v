`timescale 1ns/1ps
module alu_tb();

    reg[7:0] a, b; 
    reg subtractor; 
    wire [7:0] result;
    wire carry_bit, zero_bit; 

    alu uut
    (
        .a(a),
        .b(b),
        .subtractor(subtractor),
        .result(result),
        .carry_bit(carry_bit),
        .zero_bit(zero_bit)
    );

    initial begin
        $dumpfile("waveforms/alu_tb.vcd");
        $dumpvars(0, alu_tb);

        subtractor = 0; 
        a = 8'b11110000;
        b = 8'b00001111; 
        #10;

        subtractor = 1; 
        a = 8'b00001100; 
        b = 8'b00001100; 
        #10; 

        subtractor = 0; 
        a = 8'b11111111;
        b = 8'b00000001; 
        #10; 

        subtractor = 1; 
        a = 8'b00001111;
        b = 8'b00000101;
        #10; 

        a = 8'b00000101;
        b = 8'b00001111; 
        #10;

        $finish; 

    end
endmodule