`timescale 1ns/1ps

module accumulator_tb(); 
    reg clk, rst, load_enable;
    reg [7:0] data;
    wire [7:0] out;

    accumulator uut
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

        $dumpfile("waveforms/accumulator_tb.vcd");
        $dumpvars(0, accumulator_tb);
        rst = 1; 
        load_enable = 0; 
        #10; //starting values rst = 1, load_enable =0; 

        data = 8'b11111111; 
        rst = 0; 
        #10; //setting data equal to all 1's and reseting rst

        load_enable = 1;  //now enabling load at 30 seconds to output data. 
        #10; 

        load_enable = 0; 
        data = 8'b01010101; 
        #10; //setting load_enable to 0 so it stores all ones and changing data to see if that happens.

        rst = 1; 
        #10; 
        //ending it with a reset 

        $finish;



    end 
endmodule