`timescale 1ns / 1ps

module digital_leds(
    input wire          rst,
    input wire          clk,
    input wire [31:0]   addr,
    input wire          wen,
    input wire [31:0]   wdata,
    output wire[ 7:0]   dig_en,
    output reg          DN_A,
    output reg          DN_B,
    output reg          DN_C,
    output reg          DN_D,
    output reg          DN_E,
    output reg          DN_F,
    output reg          DN_G,
    output reg          DN_DP
    );
    
    wire [63:0] signal;
    reg  [31:0] wD;
    
    always @(posedge clk or posedge rst) begin      
        if(rst)                             wD <= 32'b0;
        else if(wen && addr[11:0] == 12'h000)     wD <= wdata;      
        else                                wD <= wD;
    end
    
    digital_tube u_digital_tube_7(.clk(clk),.rst(rst),.number(wD[31:28]),.signal(signal[7:0]));
    digital_tube u_digital_tube_6(.clk(clk),.rst(rst),.number(wD[27:24]),.signal(signal[15:8]));
    digital_tube u_digital_tube_5(.clk(clk),.rst(rst),.number(wD[23:20]),.signal(signal[23:16]));
    digital_tube u_digital_tube_4(.clk(clk),.rst(rst),.number(wD[19:16]),.signal(signal[31:24]));
    digital_tube u_digital_tube_3(.clk(clk),.rst(rst),.number(wD[15:12]),.signal(signal[39:32]));
    digital_tube u_digital_tube_2(.clk(clk),.rst(rst),.number(wD[11:8]),.signal(signal[47:40]));
    digital_tube u_digital_tube_1(.clk(clk),.rst(rst),.number(wD[7:4]),.signal(signal[55:48]));
    digital_tube u_digital_tube_0(.clk(clk),.rst(rst),.number(wD[3:0]),.signal(signal[63:56]));
 
    always @(*) begin
        case(dig_en) 
            8'b1111_1110:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[63:56];
            8'b1111_1101:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[55:48];
            8'b1111_1011:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[47:40];
            8'b1111_0111:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[39:32];
            8'b1110_1111:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[31:24];
            8'b1101_1111:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[23:16];
            8'b1011_1111:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[15:8];
            8'b0111_1111:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = signal[7:0];
            default:  {DN_A,DN_B,DN_C,DN_D,DN_E,DN_F,DN_G,DN_DP} = 8'b1111_1111;
        endcase
    end
    
    counter u_counter(
        .clk(clk),
        .rst(rst),
        .wen(wen),
        .led_en(dig_en)
    );
    
endmodule
