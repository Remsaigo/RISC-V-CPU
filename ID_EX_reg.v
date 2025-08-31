`timescale 1ns / 1ps

module ID_EX_reg(
    input wire          clk,
    input wire          rst,
    input wire          flush_pipeline,
    
    input wire          id_ram_we,
    input wire [3:0]    id_alu_op,
    input wire [31:0]   id_rD1,
    input wire [31:0]   id_rD2,
    input wire [4:0]    id_wR,
    input wire          id_rf_we,
    input wire [1:0]    id_rf_wsel,
    input wire [31:0]   id_pc4,
    input wire [31:0]   id_ext,
    input wire          id_jalr,
    input wire          id_jal,
    input wire [31:0]   id_pc,
    input wire          id_have_inst,
    input wire          forward_wr1,
    input wire          forward_wr2,
    input wire [31:0]   forward_rD1,
    input wire [31:0]   forward_rD2,
    input wire          id_alub_sel,
    
    output reg          ex_ram_we,
    output reg [3:0]    ex_alu_op,
    output reg [31:0]   ex_rD1,
    output reg [31:0]   ex_rD2,
    output reg [4:0]    ex_wR,
    output reg          ex_rf_we,
    output reg [1:0]    ex_rf_wsel,
    output reg [31:0]   ex_pc4,
    output reg [31:0]   ex_ext,
    output reg          ex_jalr,
    output reg          ex_jal,
    output reg [31:0]   ex_pc,
    output reg          ex_have_inst,
    output reg          ex_alub_sel
    );

    always @ (posedge clk or posedge rst) begin
        if(rst) ex_alub_sel <= 1'b0;
        else if(flush_pipeline) ex_alub_sel <= 1'b0;
        else    ex_alub_sel <= id_alub_sel;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_have_inst <= 1'b0;
        else if(flush_pipeline) ex_have_inst <= 1'b0;
        else    ex_have_inst <= id_have_inst;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_pc <= 32'b0;
        else if(flush_pipeline) ex_pc <= 32'b0;
        else    ex_pc <= id_pc;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_jal <= 1'b0;
        else if(flush_pipeline) ex_jal <= 1'b0;
        else    ex_jal <= id_jal;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_jalr <= 1'b0;
        else if(flush_pipeline) ex_jalr <= 1'b0;
        else    ex_jalr <= id_jalr;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_ext <= 32'b0;
        else if(flush_pipeline) ex_ext <= 32'b0;
        else    ex_ext <= id_ext;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst || flush_pipeline) ex_pc4 <= 32'b0;
        else if(flush_pipeline) ex_pc4 <= 32'b0;
        else    ex_pc4 <= id_pc4;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_rf_wsel <= 2'b0;
        else if(flush_pipeline) ex_rf_wsel <= 2'b0;
        else    ex_rf_wsel <= id_rf_wsel;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_rf_we <= 1'b0;
        else if(flush_pipeline) ex_rf_we <= 1'b0;
        else    ex_rf_we <= id_rf_we;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_ram_we <= 1'b0;
        else if(flush_pipeline) ex_ram_we <= 1'b0;
        else    ex_ram_we <= id_ram_we;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_alu_op <= 4'b0;
        else if(flush_pipeline) ex_alu_op <= 4'b0;
        else    ex_alu_op <= id_alu_op;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_rD1 <= 32'b0;
        else if(forward_wr1)    ex_rD1 <= forward_rD1;
        else    ex_rD1 <= id_rD1;
    end

    always @ (posedge clk or posedge rst) begin
        if(rst) ex_rD2 <= 32'b0;
        else if(forward_wr2)    ex_rD2 <= forward_rD2;
        else    ex_rD2 <= id_rD2;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) ex_wR <= 5'b0;
        else if(flush_pipeline) ex_wR <= 5'b0;
        else    ex_wR <= id_wR;
    end
    
endmodule
