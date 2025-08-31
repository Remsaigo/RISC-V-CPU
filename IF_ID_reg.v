`timescale 1ns / 1ps

module IF_ID_reg(
    input wire          clk,
    input wire          rst,
    input wire          pipeline_stop,
    input wire          flush_pipeline,
    
    input wire [31:0]   if_pc4,
    input wire [31:0]   if_inst,
    input wire [31:0]   if_pc,
    
    output reg [31:0]   id_pc4,
    output reg [31:0]   id_inst,
    output reg [31:0]   id_pc
    );
    
    always @ (posedge clk or posedge rst) begin
        if(rst) id_pc <= 32'b0;
        else if(flush_pipeline) id_pc <= 32'b0;
        else if(pipeline_stop)  id_pc <= id_pc;
        else    id_pc <= if_pc;
    end
    
    always @ (posedge clk or posedge rst) begin
        if(rst) id_pc4 <= 32'b0;
        else if(flush_pipeline) id_pc4 <= 32'b0;
        else if(pipeline_stop)  id_pc4 <= id_pc4;
        else    id_pc4 <= if_pc4;
    end 
    
    always @ (posedge clk or posedge rst) begin
        if(rst) id_inst <= 32'b0;
        else if(flush_pipeline) id_inst <= 32'b0;
        else if(pipeline_stop)  id_inst <= id_inst;
        else    id_inst <= if_inst;
    end 
    
endmodule
