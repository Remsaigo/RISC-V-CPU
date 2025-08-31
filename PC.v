`timescale 1ns / 1ps

`include "defines.vh"

module PC(
    input wire clk,
    input wire reset,
    input wire [31:0] din,
    input wire pipeline_stop,
    output reg [31:0] pc
    );
    
    always @ (posedge clk) begin
        if(reset)   pc <= 32'd0 - 4;
        else if(pipeline_stop)  pc <= pc; 
        else    pc <= din;
    end
    
endmodule