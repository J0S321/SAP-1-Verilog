`timescale 1ns/1ps
module sap1_computer_tb(); 
    reg clk, rst;
    wire [7:0] output_value; 
    wire halt;

    sap1_computer uut
    (
        .clk(clk),
        .rst(rst),
        .output_value(output_value),
        .halt(halt)
    );

    initial begin
        clk = 0; 
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("waveforms/sap1_computer_tb.vcd");
        $dumpvars(0, sap1_computer_tb);

        rst = 1; 
        repeat (2) @(posedge clk);
        #1;
        rst = 0; 

        wait(halt == 1'b1);
        #1; 

        $display("First output = %d", output_value);
        @(negedge clk);
        rst = 1; 

        repeat(2) @(posedge clk);
        #1; 
        rst = 0; 

        wait(halt == 1'b1);
        #1;
        $display("Second output = %d", output_value);
        $finish;
    end


endmodule