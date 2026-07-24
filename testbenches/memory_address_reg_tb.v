`timescale 1ns/1ps
module memory_address_reg_tb();
    reg clk, rst, load_enable;
    reg [3:0] address;
    wire [3:0] out;

    memory_address_reg uut
    (
        .clk(clk),
        .rst(rst),
        .load_enable(load_enable),
        .address(address),
        .out(out)
    );

    initial begin
        clk = 0; 
        forever #5 clk = ~clk; 
    end

    initial begin
        $dumpfile("waveforms/memory_address_reg_tb.vcd");
        $dumpvars(0, memory_address_reg_tb);

        rst = 1; 
        load_enable = 0; 
        address = 4'b0101; 
        #10;

        rst = 0; 
        load_enable = 1; 
        #10; 

        address = 4'b1111; 
        #10; 

        address = 4'b1100;
        #10;

        load_enable = 0; 
        address = 4'b0011; 
        #10; 

        rst = 1; 
        #10;

        $finish;
    end


endmodule