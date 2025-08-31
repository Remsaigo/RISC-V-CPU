`timescale 1ns / 1ps

module led(
    input wire        rst,
    input wire        clk,
    input wire [31:0] addr,
    input wire        we,
    input wire [31:0] wdata,
    output reg [31:0] led
);

    always @(posedge clk or posedge rst) begin
        if(rst) begin
            led <= 32'b0;
        end else if(we && addr[11:0] == 12'h060) begin
            led <= wdata;
        end else begin
            led <= led;
        end
    end

endmodule
