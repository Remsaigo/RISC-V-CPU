`timescale 1ns / 1ps

module RF(
    input wire clk,
    input wire [4:0] rR1,
    input wire [4:0] rR2,
    input wire [4:0] wR,
    input wire we,
    input wire [31:0] wD,
    output reg [31:0] rD1,
    output reg [31:0] rD2
    );
    
    reg [31:0] x[31:0];
    
    always @ (posedge clk) begin
        if(we == 1'b1 && wR != 1'b0)  x[wR] <= wD;
        else    x[wR] <= x[wR];
    end
    
    always @ (*) begin
        x[0] = 0;
        rD1 = x[rR1];
        rD2 = x[rR2];
    end
    
endmodule
