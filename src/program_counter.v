module program_counter
(
    input clk, rst, count_enable,
    output reg [3:0] out 
);

    always @(posedge clk ) begin
        if(rst)
            out <= 4'b0000; 
        else if(count_enable)
            out <= out + 4'b0001; 
    end

endmodule