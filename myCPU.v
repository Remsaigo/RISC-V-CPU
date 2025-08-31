`timescale 1ns / 1ps

`include "defines.vh"

module myCPU (
    input  wire         cpu_rst,
    input  wire         cpu_clk,

    // Interface to IROM
`ifdef RUN_TRACE
    output wire [15:0]  inst_addr,
`else
    output wire [13:0]  inst_addr,
`endif
    input  wire [31:0]  inst,
    
    // Interface to Bridge
    output wire [31:0]  Bus_addr,
    input  wire [31:0]  Bus_rdata,
    output wire         Bus_we,
    output wire [31:0]  Bus_wdata

`ifdef RUN_TRACE
    ,// Debug Interface
    output wire         debug_wb_have_inst,
    output wire [31:0]  debug_wb_pc,
    output              debug_wb_ena,
    output wire [ 4:0]  debug_wb_reg,
    output wire [31:0]  debug_wb_value
`endif
);

    wire [31:0] pc;
    wire alu_f;
    wire npc_op;
    wire [31:0] npc;
    wire [31:0] pc4;
    wire [31:0] alu_c;
    wire jalr;
    wire [2:0] sext_op;
    wire [31:0] ext;
    
    wire          mem_ram_we;
    wire [31:0]   mem_alu_c;
    wire [31:0]   mem_rD2;
    wire [4:0]    mem_wR;
    wire          mem_rf_we;
    wire [1:0]    mem_rf_wsel;
    
    wire [4:0]  wb_wR;
    wire [31:0] wb_rdo;
    wire        wb_rf_we;
    wire [31:0] wb_wD;
    
    wire [31:0] pc_jump;
     
    wire pipeline_stop;
    wire flush_pipeline;

    wire flush_id_ex;
    wire forward_wr1;
    wire forward_wr2;
    wire [31:0] forward_rD1;
    wire [31:0] forward_rD2;

    wire flush = flush_pipeline || flush_id_ex;

    NPC u_npc(
        .pc(pc),
        .pc_jump(pc_jump),
        .op(npc_op),
        .pc4(pc4),
        .npc(npc)
    );
    
    PC u_pc(
        .reset(cpu_rst),
        .clk(cpu_clk),
        .din(npc),
        .pipeline_stop(pipeline_stop),
        .pc(pc)
    );
    
    assign inst_addr = pc[15:2];
    
    wire [31:0] id_pc4;
    wire [31:0] id_inst;
    wire [31:0] id_pc;
    IF_ID_reg u_IF_ID_reg(
        .clk(cpu_clk),
        .rst(cpu_rst),
        .pipeline_stop(pipeline_stop),
        .flush_pipeline(flush_pipeline),
        .if_pc4(pc4),
        .if_inst(inst),
        .if_pc(pc),
        .id_pc4(id_pc4),
        .id_inst(id_inst),
        .id_pc(id_pc)
    );
    
    SEXT u_sext(
        .op(sext_op),
        .din(id_inst[31:7]),
        .ext(ext)
    );
    
    wire [1:0] rf_wsel;
    
    wire rf_we;
    wire [31:0] rD1;
    wire [31:0] rD2;
    RF u_rf(
        .clk(cpu_clk),
        .rR1(id_inst[19:15]),
        .rR2(id_inst[24:20]),
        .wR(wb_wR),
        .we(wb_rf_we),
        .wD(wb_wD),
        .rD1(rD1),
        .rD2(rD2)
    );

    wire ram_we;
    wire [3:0] alu_op;
    wire alub_sel;
    wire id_rf1;
    wire id_rf2;
    wire jal;
    wire have_inst;
    Controller u_controller(
        .opcode(id_inst[6:0]),
        .funct3(id_inst[14:12]),
        .funct7(id_inst[31:25]),
        .jalr(jalr),
        .jal(jal),
        .sext_op(sext_op),
        .ram_we(ram_we),
        .alu_op(alu_op),
        .alub_sel(alub_sel),
        .rf_we(rf_we),
        .rf_wsel(rf_wsel),
        .id_rf1(id_rf1),
        .id_rf2(id_rf2),
        .have_inst(have_inst)
    );
    
    wire ex_ram_we;
    wire [3:0]    ex_alu_op;
    wire [31:0]   ex_rD1;
    wire [31:0]   ex_rD2;
    wire [4:0]    ex_wR;
    wire          ex_rf_we;
    wire [1:0]    ex_rf_wsel;
    wire [31:0]   ex_pc4;
    wire [31:0]   ex_ext;
    wire          ex_jal;
    wire [31:0]   ex_pc;
    wire [31:0]   ex_jalr;
    wire          ex_have_inst;
    wire          ex_alub_sel;
    ID_EX_reg u_ID_EX_reg(
        .clk(cpu_clk),
        .rst(cpu_rst),
        .id_ram_we(ram_we),
        .id_alu_op(alu_op),
        .id_rD1(rD1),
        .id_rD2(rD2),
        .id_wR(id_inst[11:7]),
        .id_rf_we(rf_we),
        .id_rf_wsel(rf_wsel),
        .id_pc4(id_pc4),
        .id_ext(ext),
        .id_jalr(jalr),
        .id_jal(jal),
        .id_pc(id_pc),
        .id_have_inst(have_inst),
        .id_alub_sel(alub_sel),
        .flush_pipeline(flush),
        .forward_wr1(forward_wr1),
        .forward_wr2(forward_wr2),
        .forward_rD1(forward_rD1),
        .forward_rD2(forward_rD2),
        .ex_ram_we(ex_ram_we),
        .ex_alu_op(ex_alu_op),
        .ex_rD1(ex_rD1),
        .ex_rD2(ex_rD2),
        .ex_wR(ex_wR),
        .ex_rf_we(ex_rf_we),
        .ex_rf_wsel(ex_rf_wsel),
        .ex_pc4(ex_pc4),
        .ex_ext(ex_ext),
        .ex_jalr(ex_jalr),
        .ex_jal(ex_jal),
        .ex_pc(ex_pc),
        .ex_have_inst(ex_have_inst),
        .ex_alub_sel(ex_alub_sel)
    );

    wire [31:0] ex_op_B;
    ALU_multiplexer u_alu_multiplexer(
        .rD2(ex_rD2),
        .ext(ex_ext),
        .alub_sel(ex_alub_sel),
        .op_B(ex_op_B)
    );
    
    ALU u_alu(
        .op(ex_alu_op),
        .op_A(ex_rD1),
        .op_B(ex_op_B),
        .c(alu_c),
        .f(alu_f)
    );
    
    jump_action u_jump_action(
        .alu_f(alu_f),
        .jalr(ex_jalr),
        .jal(ex_jal),
        .pc(ex_pc),
        .ext(ex_ext),
        .alu_c(alu_c),
        .npc_op(npc_op),
        .pc_jump(pc_jump)
    );
    
    control_hazard_detection u_control_hazard_detection(
        .npc_op(npc_op),
        .flush_pipeline(flush_pipeline)
    );
    
    wire [31:0] ex_wD;
    wD_multiplexer1 u_wD_multiplexer1(
        .sel(ex_rf_wsel),
        .alu_c(alu_c),
        .ext(ex_ext),
        .pc4(ex_pc4),
        .data(ex_wD)
    );
    
    wire        mem_have_inst;
    wire [31:0] mem_pc;
    wire [31:0] mem_wD;
    EX_MEM_reg u_EX_MEM_reg(
        .clk(cpu_clk),
        .rst(cpu_rst),
        .ex_ram_we(ex_ram_we),
        .ex_alu_c(alu_c),
        .ex_rD2(ex_rD2),
        .ex_wR(ex_wR),
        .ex_rf_we(ex_rf_we),
        .ex_rf_wsel(ex_rf_wsel),
        .ex_have_inst(ex_have_inst),
        .ex_pc(ex_pc),
        .ex_wD(ex_wD),
        .mem_ram_we(mem_ram_we),
        .mem_alu_c(mem_alu_c),
        .mem_rD2(mem_rD2),
        .mem_wR(mem_wR),
        .mem_rf_we(mem_rf_we),
        .mem_rf_wsel(mem_rf_wsel),
        .mem_have_inst(mem_have_inst),
        .mem_pc(mem_pc),
        .mem_wD(mem_wD)
    );
    
    wire [31:0] t_wD;
    wD_multiplexer2 u_wD_multiplexer2(
        .rdo(Bus_rdata),
        .mem_wD(mem_wD),
        .sel(mem_rf_wsel),
        .t_wD(t_wD)
    );
    
    wire        wb_have_inst;
    wire [31:0] wb_pc;
    MEM_WB_reg u_MEM_WB_reg(
        .clk(cpu_clk),
        .rst(cpu_rst),
        .mem_wR(mem_wR),
        .mem_rf_we(mem_rf_we),
        .mem_wD(t_wD),
        .mem_have_inst(mem_have_inst),
        .mem_pc(mem_pc),
        .wb_wR(wb_wR),
        .wb_rf_we(wb_rf_we),
        .wb_wD(wb_wD),
        .wb_have_inst(wb_have_inst),
        .wb_pc(wb_pc)
    );
    
    data_hazard_detection u_data_hazard_detection(
        .id_rR1(id_inst[19:15]),
        .id_rR2(id_inst[24:20]),
        .id_rf1(id_rf1),
        .id_rf2(id_rf2),
        .ex_rf_we(ex_rf_we),
        .mem_rf_we(mem_rf_we),
        .wb_rf_we(wb_rf_we),
        .ex_wR(ex_wR),
        .mem_wR(mem_wR),
        .wb_wR(wb_wR),
        .ex_rf_wsel(ex_rf_wsel),
        .ex_wD(ex_wD),
        .mem_wD(t_wD),
        .wb_wD(wb_wD),
        .flush_id_ex(flush_id_ex),
        .forward_wr1(forward_wr1),
        .forward_wr2(forward_wr2),
        .forward_rD1(forward_rD1),
        .forward_rD2(forward_rD2),
        .pipeline_stop(pipeline_stop)
    );
    
    assign Bus_addr = mem_alu_c;
    assign Bus_we = mem_ram_we;
    assign Bus_wdata = mem_rD2;

`ifdef RUN_TRACE
    // Debug Interface
    assign debug_wb_have_inst = wb_have_inst;
    assign debug_wb_pc        = wb_pc;
    assign debug_wb_ena       = wb_rf_we;
    assign debug_wb_reg       = wb_wR;
    assign debug_wb_value     = wb_wD;
`endif

endmodule
