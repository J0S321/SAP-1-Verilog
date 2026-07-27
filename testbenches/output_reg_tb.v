`timescale 1ns/1ps
module output_reg_tb();
    reg clk, rst, load_enable;
    reg [7:0] data;
    wire [7:0] out;
    
    output_reg uut
    (
        .clk(clk),
        .rst(rst),
        .load_enable(load_enable),
        .data(data),
        .out(out)
    );

    initial begin
        clk = 0; 
        forever #5 clk = ~clk;
    end


    initial begin
        $dumpfile("waveforms/output_reg_tb.vcd");
        $dumpvars(0, output_reg_tb);

        rst = 1; 
        load_enable = 0; 
        data = 8'b00000001;
        #10;

        rst = 0;
        load_enable = 1; 
        #10;

        data = 8'b00001100;
        #10;

        data = 8'b11001100;
        #10;

        load_enable = 0; 
        data = 8'b11111111; 
        #10; 

        rst = 1; 
        #10; 

        $finish; 
        
    end
endmodule