`timescale 1ns / 1ps

module EX_MEM_reg(
    input wire          clk,
    input wire          rst,
    
    input wire          ex_ram_we,
    input wire [31:0]   ex_alu_c,
    input wire [31:0]   ex_rD2,
    input wire [4:0]    ex_wR,
    input wire          ex_rf_we,
    input wire [1:0]    ex_rf_wsel,
    input wire          ex_have_inst,
    input wire [31:0]   ex_pc,
    input wire [31:0]   ex_wD,
    
    output reg          mem_ram_we,
    output reg [31:0]   mem_alu_c,
    output reg [31:0]   mem_rD2,
    output reg [4:0]    mem_wR,
    output reg          mem_rf_we,
    output reg [1:0]    mem_rf_wsel,
    output reg          mem_have_inst,
    output reg [31:0]   mem_pc,
    output reg [31:0]   mem_wD
    );
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_wD <= 32'b0;
        else    mem_wD <= ex_wD;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_pc <= 32'b0;
        else    mem_pc <= ex_pc;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_have_inst <= 1'b0;
        else    mem_have_inst <= ex_have_inst;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_rf_wsel <= 2'b0;
        else    mem_rf_wsel <= ex_rf_wsel;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_rf_we <= 1'b0;
        else    mem_rf_we <= ex_rf_we;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_ram_we <= 1'b0;
        else    mem_ram_we <= ex_ram_we;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_alu_c <= 32'b0;
        else    mem_alu_c <= ex_alu_c;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_rD2 <= 32'b0;
        else    mem_rD2 <= ex_rD2;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) mem_wR <= 5'b0;
        else    mem_wR <= ex_wR;
    end
    
endmodule
