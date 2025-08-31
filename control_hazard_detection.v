`timescale 1ns / 1ps

module control_hazard_detection(
    input wire npc_op,
    output reg flush_pipeline
    );
    
    always @ (*) begin
        if(npc_op)  flush_pipeline = 1;
        else        flush_pipeline = 0;
    end
    
endmodule
