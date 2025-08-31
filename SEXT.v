`timescale 1ns / 1ps

`include "defines.vh"

module SEXT(
    input wire [2:0] op,
    input wire [24:0] din,
    output reg [31:0] ext
    );
    
    always @ (*) begin
        if(op == `EXT_I) begin
            if(din[24] == 1'b0) ext = {20'b0, din[24:13]};
            else    ext = {20'hfffff, din[24:13]};
        end else if(op == `EXT_S) begin
            if(din[24] == 1'b0) ext = {20'b0, din[24:18], din[4:0]};
            else    ext = {20'hfffff, din[24:18], din[4:0]};
        end else if(op == `EXT_B) begin
            if(din[24] == 1'b0) ext = {20'b0, din[0], din[23:18], din[4:1], 1'b0};
            else    ext = {20'hfffff, din[0], din[23:18], din[4:1], 1'b0};
        end else if(op == `EXT_U) begin
            ext = {din[24:5], 12'b0};
        end else begin
            if(din[24] == 1'b0) ext = {12'b0, din[12:5], din[13], din[23:14], 1'b0};
            else    ext = {12'hFFF, din[12:5], din[13], din[23:14], 1'b0};
        end
    end
    
endmodule