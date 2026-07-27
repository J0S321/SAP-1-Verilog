module control_unit
(
    input clk, rst,
    input [3:0] opcode,
    output pc_count_enable, pc_output_enable, mar_load_enable,
    output ram_output_enable, ir_load_enable, ir_output_enable, accumulator_load_enable,
    output accumulator_output_enable, b_load_enable,
    output subtractor, alu_output_enable, output_reg_load_enable, 
    output halt
);
    reg [12:0] control_word; 
    reg [2:0] step;

    assign {
        pc_count_enable,
        pc_output_enable,
        mar_load_enable,
        ram_output_enable,
        ir_load_enable,
        ir_output_enable,
        accumulator_load_enable,
        accumulator_output_enable,
        b_load_enable,
        subtractor,
        alu_output_enable,
        output_reg_load_enable,
        halt
    } = control_word;

    
    always @(posedge clk) begin

        if(rst)
            step <= 3'b000; 
        else if(step == 3'b100)
            step <= 3'b000;
        else if(halt)
            step <= step; 
        else
            step <= step + 1'b1; 
    end

    always @(*) begin
        control_word = 13'b0; 

        if(!rst) begin
            case(step)
                3'b000: begin
                    control_word = 13'b0_1_1_0_0_0_0_0_0_0_0_0_0;//Placing current PC address into the bus and the MAR collects it 
                end

                3'b001: begin
                    control_word = 13'b1_0_0_1_1_0_0_0_0_0_0_0_0;//PC points to next instruction. Now we load MAR's address into RAM, were we output it to the bus so that the Instruction register can collect it. 
                end

                3'b010: begin
                    case(opcode)
                        4'b0000, 4'b0001, 4'b0010: begin //LDA | ADD| SUB
                            control_word = 13'b0_0_1_0_0_1_0_0_0_0_0_0_0;//Outputing IR values into bus and loading it into MAR 
                        end
                        4'b1110: begin //OUT
                            control_word = 13'b0_0_0_0_0_0_0_1_0_0_0_1_0;
                        end
                        4'b1111: begin //HALT
                            control_word = 13'b0_0_0_0_0_0_0_0_0_0_0_0_1;
                        end
                        default: begin
                            control_word = 13'b0;
                        end

                    endcase
                end

                3'b011: begin
                    case(opcode)
                        4'b0000: begin //LDA
                            control_word = 13'b0_0_0_1_0_0_1_0_0_0_0_0_0;//MAR -> RAM. RAM value then gets loaded into the bus and goes into register A. 
                        end
                        4'b0001, 4'b0010: begin //ADD | SUB
                            control_word = 13'b0_0_0_1_0_0_0_0_1_0_0_0_0;//MAR -> RAM. RAM value then gets loaded into bus again but this time it goes into register B. 
                        end

                        default: begin
                            control_word = 13'b0;
                        end

                    endcase
                end

                3'b100: begin
                    case(opcode)
                        //LDA does not need a four step thus it will go into the defualt bin
                        4'b0001: begin //ADD
                            control_word = 13'b0_0_0_0_0_0_1_0_0_0_1_0_0; //result of ALU gets loaded into bus and then goes into register A
                        end
                        4'b0010: begin//SUB
                            control_word = 13'b0_0_0_0_0_0_1_0_0_1_1_0_0;//MAR -> RAM. RAM value gets loaded into the bus again and goes into regsiter B, but this time the subtract flag is enabled so that we cna subtract 
                        end

                        default: begin
                            control_word = 13'b0;
                        end

                    endcase
                end
                default: begin
                    control_word = 13'b0;
                end
            endcase
        end

    end


endmodule 