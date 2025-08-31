`timescale 1ns / 1ps

module button(
    input  wire         rst,
    input  wire         clk,
    input  wire [31:0]  addr,
    input  wire [4:0]   button,
    output reg  [31:0]  rdata
);

    always @(*) begin
        if(rst) begin
            rdata = 32'd0;
        end else begin
            rdata = {27'd0,button};
        end
    end

endmodule
