`timescale 1ns / 1ps

module counter(
    input wire clk,         
    input wire rst,        
    input wire wen,     
    output reg [7:0] led_en 
);  
    
    reg inc;
    wire count_end;
    reg [24:0] count;

    always @(posedge clk or posedge rst) begin      
        if(rst)              inc <= 1'b0;
        else if(wen)        inc <= 1'b1;
        else                inc <= inc;
    end

    assign count_end = inc & (count==25'd29999);  

    always @(posedge clk or posedge rst) begin      
        if(rst)     count <= 25'd0;
        else if(count_end)   count <= 25'd0;
        else if(inc)     count <= count + 25'd1;
        else   count <= count;
    end

    always @(posedge clk or posedge rst) begin
        if(rst)   led_en <= 8'b1111_1110;
        else if(count_end)    led_en <= {led_en[6:0],led_en[7]};  
        else    led_en <= led_en;
    end

endmodule
