module alu
(
    input [7:0] a, b,
    input subtractor, 
    output [7:0] result, 
    output carry_bit, zero_bit
);
    wire c1,c2,c3,c4,c5,c6,c7;
    wire [7:0] modified_b;
    
    assign modified_b = subtractor ? ~b : b; 

    full_adder f1
    (
        .a(a[0]),
        .b(modified_b[0]),
        .carry_in(subtractor),
        .sum(result[0]),
        .carry_out(c1)
    );
    full_adder f2
    (
        .a(a[1]),
        .b(modified_b[1]),
        .carry_in(c1),
        .sum(result[1]),
        .carry_out(c2)
    );
    full_adder f3
    (
        .a(a[2]),
        .b(modified_b[2]),
        .carry_in(c2),
        .sum(result[2]),
        .carry_out(c3)
    );
    full_adder f4
    (
        .a(a[3]),
        .b(modified_b[3]),
        .carry_in(c3),
        .sum(result[3]),
        .carry_out(c4)
    );
    full_adder f5
    (
        .a(a[4]),
        .b(modified_b[4]),
        .carry_in(c4),
        .sum(result[4]),
        .carry_out(c5)
    );
    full_adder f6
    (
        .a(a[5]),
        .b(modified_b[5]),
        .carry_in(c5),
        .sum(result[5]),
        .carry_out(c6)
    );
    full_adder f7
    (
        .a(a[6]),
        .b(modified_b[6]),
        .carry_in(c6),
        .sum(result[6]),
        .carry_out(c7)
    );
    full_adder f8
    (
        .a(a[7]),
        .b(modified_b[7]),
        .carry_in(c7),
        .sum(result[7]),
        .carry_out(carry_bit)
    );

    assign zero_bit = (result == 8'b00000000);



endmodule 