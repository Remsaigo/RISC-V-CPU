`timescale 1ns / 1ps

`include "defines.vh"

module NPC(
    input wire [31:0]   pc,
    input wire [31:0]   pc_jump,
    input wire          op,
    output reg [31:0]   npc,
    output reg [31:0]   pc4
    );
    
    always @ (*) begin
        pc4 = pc + 4;
        if(op)  npc = pc_jump;
        else    npc = pc4;
    end
    
endmodule