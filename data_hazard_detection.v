`timescale 1ns / 1ps

`include "defines.vh"

module data_hazard_detection(
    input wire [4:0]    id_rR1,
    input wire [4:0]    id_rR2,
    input wire          id_rf1,
    input wire          id_rf2,
    
    input wire          ex_rf_we,
    input wire          mem_rf_we,
    input wire          wb_rf_we,
    
    input wire [4:0]    ex_wR,
    input wire [4:0]    mem_wR,
    input wire [4:0]    wb_wR,

    input wire [1:0]    ex_rf_wsel,

    input wire [31:0]   ex_wD,
    input wire [31:0]   mem_wD,
    input wire [31:0]   wb_wD,

    output reg          pipeline_stop,
    output reg          flush_id_ex,
    output reg          forward_wr1,
    output reg          forward_wr2,
    output reg [31:0]   forward_rD1,
    output reg [31:0]   forward_rD2  
    );
    
    wire rs1_id_wb_hazard = (wb_wR == id_rR1) & wb_rf_we & id_rf1 & (wb_wR != 5'b0);
    wire rs2_id_wb_hazard = (wb_wR == id_rR2) & wb_rf_we & id_rf2 & (wb_wR != 5'b0);
    
    wire rs1_id_mem_hazard = (mem_wR == id_rR1) & mem_rf_we & id_rf1 & (mem_wR != 5'b0);
    wire rs2_id_mem_hazard = (mem_wR == id_rR2) & mem_rf_we & id_rf2 & (mem_wR != 5'b0);
    
    wire rs1_id_ex_hazard = (ex_wR == id_rR1) & ex_rf_we & id_rf1 & (ex_wR != 5'b0);
    wire rs2_id_ex_hazard = (ex_wR == id_rR2) & ex_rf_we & id_rf2 & (ex_wR != 5'b0);
    
    wire load_use_hazard = (rs1_id_ex_hazard || rs2_id_ex_hazard) && (ex_rf_wsel == 2'b11);
        
    always @ (*) begin
        if(rs1_id_ex_hazard || rs1_id_mem_hazard || rs1_id_wb_hazard)   forward_wr1 = 1;
        else    forward_wr1 = 0;
    end
    
    always @ (*) begin
        if(rs2_id_ex_hazard || rs2_id_mem_hazard || rs2_id_wb_hazard)   forward_wr2 = 1;
        else    forward_wr2 = 0;
    end

    always @ (*) begin
        if(rs1_id_ex_hazard)    forward_rD1 = ex_wD;
        else if(rs1_id_mem_hazard)  forward_rD1 = mem_wD;
        else if(rs1_id_wb_hazard)   forward_rD1 = wb_wD;
        else    forward_rD1 = 32'b0;
    end

    always @ (*) begin
        if(rs2_id_ex_hazard)    forward_rD2 = ex_wD;
        else if(rs2_id_mem_hazard)  forward_rD2 = mem_wD;
        else if(rs2_id_wb_hazard)   forward_rD2 = wb_wD;
        else    forward_rD2 = 32'b0;
    end

    always @ (*) begin
        if(load_use_hazard) begin
            pipeline_stop = 1'b1;
            flush_id_ex = 1'b1;
        end else begin
            pipeline_stop = 1'b0;
            flush_id_ex = 1'b0;
        end
    end

endmodule
