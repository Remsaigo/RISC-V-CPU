`timescale 1ns / 1ps

module digital_tube (
    input  wire clk,
    input  wire rst,
    input  wire [3:0] number,
    output reg  [7:0] signal
);
   
    always @(*) begin
        case (number)
            4'd0: signal=8'b00000011;
            4'd1: signal=8'b10011111;
            4'd2: signal=8'b00100101;
            4'd3: signal=8'b00001101;
            4'd4: signal=8'b10011001;
            4'd5: signal=8'b01001001;
            4'd6: signal=8'b01000001;
            4'd7: signal=8'b00011111;
            4'd8: signal=8'b00000001;
            4'd9: signal=8'b00011001;
            4'd10: signal=8'b00010001;
            4'd11: signal=8'b11000001;
            4'd12: signal=8'b11100101;
            4'd13: signal=8'b10000101;
            4'd14: signal=8'b01100001;
            4'd15: signal=8'b01110001;
            default: signal=8'b11111111;
        endcase
    end

endmodule //Nixie_tube
