module memory_address_reg
(
    input clk, rst, load_enable, 
    input [3:0] address,
    output reg [3:0] out
);

    always @(posedge clk) begin
        if(rst)
            out <= 4'b0000;
        else if(load_enable)
            out <= address;

    end

endmodule