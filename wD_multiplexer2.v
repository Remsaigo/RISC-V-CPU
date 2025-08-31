`timescale 1ns / 1ps

`include "defines.vh"

module wD_multiplexer2(
    input wire [31:0]   rdo,
    input wire [31:0]   mem_wD,
    input wire [31:0]   sel,
    output reg [31:0]   t_wD
    );
    
    always @ (*) begin
        if(sel == `WB_DR)   t_wD = rdo;
        else    t_wD = mem_wD;
    end
    
endmodule
