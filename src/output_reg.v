module output_reg
(
    input clk, rst, load_enable, 
    input [7:0] data, 
    output reg[7:0] out
); 

    always @(posedge clk) begin
        if(rst)
            out <= 8'b00000000;
        else if(load_enable)
            out <= data; 
    end



endmodule