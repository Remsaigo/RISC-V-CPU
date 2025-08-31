`timescale 1ns / 1ps

`include "defines.vh"

module ALU_multiplexer(
    input wire [31:0] rD2,
    input wire [31:0] ext,
    input wire alub_sel,
    output reg [31:0] op_B
    );
    
    always @ (*) begin
        if(alub_sel == `ALUB_RS2)   op_B = rD2;
        else    op_B = ext;
    end
endmodule
