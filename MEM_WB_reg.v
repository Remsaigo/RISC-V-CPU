`timescale 1ns / 1ps

module MEM_WB_reg(
    input wire          clk,
    input wire          rst,
    
    input wire [4:0]    mem_wR,
    input wire          mem_rf_we,
    input wire [31:0]   mem_wD,
    input wire          mem_have_inst,
    input wire [31:0]   mem_pc,
    
    output reg [4:0]    wb_wR,
    output reg          wb_rf_we,
    output reg [31:0]   wb_wD,
    output reg          wb_have_inst,
    output reg [31:0]   wb_pc
    );
    
    always @ (posedge clk or posedge rst) begin
        if(rst) wb_pc <= 32'b0;
        else    wb_pc <= mem_pc;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) wb_have_inst <= 1'b0;
        else    wb_have_inst <= mem_have_inst;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) wb_wD <= 32'b0;
        else    wb_wD <= mem_wD;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) wb_rf_we <= 1'b0;
        else    wb_rf_we <= mem_rf_we;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) wb_wR <= 5'b0;
        else    wb_wR <= mem_wR;
    end
    
endmodule
