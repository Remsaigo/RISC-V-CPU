`timescale 1ns / 1ps

`include "defines.vh"

module ALU(
    input wire [3:0] op,
    input wire signed [31:0] op_A,
    input wire [31:0] op_B,
    output reg [31:0] c,
    output reg f
    );
    
    reg signed [31:0] sub_out;
    
    
    always @ (*) begin
        sub_out = op_A - op_B;
        if(op[3] == 1'b0) begin   
            f = 0;
            case(op)
                `ALU_ADD:   c = op_A + op_B;
                `ALU_SUB:   c = op_A - op_B;
                `ALU_AND:   c = op_A & op_B;
                `ALU_OR:    c = op_A | op_B;
                `ALU_XOR:   c = op_A ^ op_B;
                `ALU_SLL:   c = op_A << op_B[4:0];
                `ALU_SRL:   c = op_A >> op_B[4:0];
                default:    c = op_A >>> op_B[4:0];
            endcase
        end
        else begin
            case(op)
                `ALU_BEQ: begin
                    if(sub_out == 1'b0) f = 1;
                    else    f = 0;
                end
                `ALU_BNE: begin
                    if(sub_out == 1'b0) f = 0;
                    else    f = 1;
                end
                `ALU_BLT: begin
                    if(sub_out[31])  f = 1;
                    else    f = 0;
                end
                default: begin
                    if(sub_out[31]) f = 0;
                    else    f = 1;
                end
            endcase
        end
    end
    
endmodule
