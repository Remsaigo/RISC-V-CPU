`timescale 1ns / 1ps

module jump_action(
    input wire          alu_f,
    input wire          jalr,
    input wire          jal,
    input wire [31:0]   pc,
    input wire [31:0]   ext,
    input wire [31:0]   alu_c,
    output reg          npc_op,
    output reg [31:0]   pc_jump
    );
    
    always @ (*) begin
        if(alu_f || jal)   pc_jump = pc + ext;
        else   pc_jump = alu_c;
    end
    
    always @ (*) begin
        if(alu_f || jal || jalr)   npc_op = 1;
        else   npc_op = 0;
    end
    
endmodule
