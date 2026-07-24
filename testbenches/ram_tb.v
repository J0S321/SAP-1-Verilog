`timescale 1ns/1ps
module ram_tb();
    reg clk, write_enable;
    reg [3:0] address;
    reg [7:0] data_in; 
    wire [7:0] out; 

    ram uut
    (
        .clk(clk),
        .write_enable(write_enable),
        .address(address),
        .data_in(data_in),
        .out(out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("waveforms/ram_tb.vcd");
        $dumpvars(0,ram_tb);

        write_enable = 0;
        address = 4'b0101; 
        data_in = 8'b11111111;
        #10; 

        write_enable = 1; 
        #10; 

        address = 4'b0000; 
        data_in = 8'b10101010;
        #10; 

        address = 4'b1100;
        data_in = 8'b00000000;
        #10;

        address = 4'b1010;
        data_in = 8'b11110000;
        #10;

        address = 4'b0000;
        data_in = 8'b00001111;
        write_enable = 0; 
        #10;

        address = 4'b1111; 
        data_in = 8'b00000011;
        #10;

        $finish; 


    end

endmodule