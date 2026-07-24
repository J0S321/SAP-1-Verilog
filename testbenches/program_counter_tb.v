`timescale 1ns/1ps
module program_counter_tb();
    reg clk, rst, count_enable;
    wire [3:0] out;

    program_counter uut
    (
        .clk(clk),
        .rst(rst),
        .count_enable(count_enable),
        .out(out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end

    initial begin

        $dumpfile("waveforms/program_counter_tb.vcd");
        $dumpvars(0, program_counter_tb);

        rst = 1; 
        count_enable = 0; 
        #10; 
        
        rst = 0;
        count_enable = 1; 
        #60; 
        
        rst = 1;
        #10; 

        $finish; 

    end


endmodule