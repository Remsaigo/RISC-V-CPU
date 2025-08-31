`timescale 1ns / 1ps

`include "defines.vh"

module Controller(
    input wire [6:0] opcode,
    input wire [2:0] funct3,
    input wire [6:0] funct7,
    output reg jalr,
    output reg jal,
    output reg [2:0] sext_op,
    output reg ram_we,
    output reg [3:0] alu_op,
    output reg alub_sel,
    output reg rf_we,
    output reg [1:0] rf_wsel,
    output reg id_rf1,
    output reg id_rf2,
    output reg have_inst
    );
    
    always @(*) begin
        if(opcode == 7'b0110011 || opcode == 7'b0010011 || opcode == 7'b0100011 || opcode == 7'b1100011 || opcode == 7'b0000011 || opcode == 7'b1100111 || opcode == 7'b0110111 || opcode == 7'b1101111)    have_inst = 1;
        else    have_inst = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b0110011 || opcode == 7'b0010011 || opcode == 7'b0000011 || opcode == 7'b0100011 || opcode == 7'b1100011 || opcode == 7'b1100111)    id_rf1 = 1;
        else    id_rf1 = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b0110011 || opcode == 7'b0000011 || opcode == 7'b0100011 || opcode == 7'b1100011 || opcode == 7'b1100111)    id_rf2 = 1;
        else    id_rf2 = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b1101111)    jal = 1;
        else    jal = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b1100111)    jalr = 1;
        else    jalr = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b0110011 || opcode == 7'b0010011 || opcode == 7'b0000011 || opcode == 7'b1100111)    sext_op = `EXT_I;
        else if(opcode == 7'b0100011)   sext_op = `EXT_S;
        else if(opcode == 7'b1100011)   sext_op = `EXT_B;
        else if(opcode == 7'b0110111)   sext_op = `EXT_U;
        else    sext_op = `EXT_J;
    end
    
    always @ (*) begin
        if(opcode == 7'b0100011)    ram_we = 1;
        else    ram_we = 0;
    end
    
    always @ (*) begin
        if(opcode == 7'b1100011) begin
            case(funct3)
                3'b000: alu_op = `ALU_BEQ;
                3'b001: alu_op = `ALU_BNE;
                3'b100: alu_op = `ALU_BLT;
                3'b101: alu_op = `ALU_BGE;
            endcase   
        end else if(opcode == 7'b0000011)   alu_op = `ALU_ADD;
        else if(opcode == 7'b0010011) begin
            case(funct3)
                3'b000: alu_op = `ALU_ADD;
                3'b111: alu_op = `ALU_AND;
                3'b110: alu_op = `ALU_OR;
                3'b100: alu_op = `ALU_XOR;
                3'b001: alu_op = `ALU_SLL;
                default: begin
                    if(funct7 == 7'b0000000) alu_op = `ALU_SRL;
                    else    alu_op = `ALU_SRA;
                end
            endcase
        end else if(opcode == 7'b0100011)   alu_op = `ALU_ADD;
        else if(opcode == 7'b0110011) begin
            case(funct3)
                3'b000: begin
                    if(funct7 == 7'b0000000)    alu_op = `ALU_ADD;
                    else    alu_op = `ALU_SUB;
                end
                3'b111: alu_op = `ALU_AND;
                3'b110: alu_op = `ALU_OR;
                3'b100: alu_op = `ALU_XOR;
                3'b001: alu_op = `ALU_SLL;
                default: begin
                    if(funct7 == 7'b0000000)    alu_op = `ALU_SRL;
                    else    alu_op = `ALU_SRA;
                end
            endcase
        end else    alu_op = `ALU_ADD;
    end
    
    always @ (*) begin
        if(opcode == 7'b1101111 || opcode == 7'b0110011 || opcode == 7'b1100011) alub_sel = `ALUB_RS2;
        else    alub_sel = `ALUB_EXT;
    end
    
    always @ (*) begin
        if(opcode == 7'b1100011 || opcode == 7'b0100011)    rf_we = 0;
        else    rf_we = 1;
    end
    
    always @ (*) begin
        if(opcode == 7'b0110111)    rf_wsel = `WB_EXT;
        else if(opcode == 7'b1101111 || opcode == 7'b1100111)   rf_wsel = `WB_PC4;
        else if(opcode == 7'b0000011)   rf_wsel = `WB_DR;
        else    rf_wsel = `WB_ALU;
    end
    
endmodule
