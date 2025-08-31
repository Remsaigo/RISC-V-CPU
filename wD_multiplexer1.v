`timescale 1ns / 1ps

module wD_multiplexer1(
    input wire [1:0] sel,
    input wire [31:0] alu_c,
    input wire [31:0] ext,
    input wire [31:0] pc4,
    output reg [31:0] data 
    );
    
    always @ (*) begin
        if(sel == `WB_ALU)  data = alu_c;
        else if(sel == `WB_EXT) data = ext;
        else if(sel == `WB_PC4)  data = pc4;
        else data = 32'b0;
    end
    
endmodule