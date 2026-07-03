// PipelineTop.v
`include "IFU.v"
`include "DU.v"
`include "EU.v"
`include "MU.v"
`include "WriteBack.v"

module PipelinedTop(input wire clk, reset_n);
    wire [31:0] InstrD, PC_OutD, PC_Plus4D;

    // DU → EU
    wire RegWriteE, MemWriteE, BranchE, JumpE, JumpRegE;
    wire [1:0] ResultSrcE, ALUSrcE;
    wire [2:0] ALU_ControlE, funct3E;
    wire [31:0] RD1E, RD2E, ImmExtE, PC_OutE, PC_Plus4E;
    wire [4:0] RDE;

    // EU → IFU (feedback)
    wire [1:0] PCSrcE;
    wire [31:0] PC_TargetE;

    // EU → MU
    wire RegWriteM, MemWriteM;
    wire [1:0] ResultSrcM;
    wire [31:0] ALUResultM, WriteDataM, PC_Plus4M;
    wire [4:0] RDM;

    // MU → WB 
    wire RegWriteW;
    wire [1:0] ResultSrcW;
    wire [31:0] ALUResultW, ReadDataW, PC_Plus4W;
    wire [4:0] RDW;

    // WB → DU
    wire [31:0] ResultW;

    // ============================================================
    // IFU
    // ============================================================
    IFU ifu (
        .clk(clk),
        .reset_n(reset_n),

        .PCSrcE(PCSrcE),
        .PC_TargetE(PC_TargetE),



        .InstrD(InstrD),
        .PC_OutD(PC_OutD),
        .PC_Plus4D(PC_Plus4D)
    );

    // ============================================================
    // DU
    // ============================================================
    DU du (
        .InstrD(InstrD),
        .PC_OutD(PC_OutD),
        .PC_Plus4D(PC_Plus4D),

        .ResultW(ResultW),
        .RDW(RDW),
        .RegWriteW(RegWriteW),

        .clk(clk),
        .reset_n(reset_n),

        .RegWriteE(RegWriteE),
        .MemWriteE(MemWriteE),
        .ResultSrcE(ResultSrcE),
        .ALUSrcE(ALUSrcE),
        .ALU_ControlE(ALU_ControlE),
        .BranchE(BranchE),
        .JumpLinkE(JumpE),
        .JumpLinkRegisterE(JumpRegE),

        .RD1E(RD1E),
        .RD2E(RD2E),
        .ImmExtE(ImmExtE),
        .RDE(RDE),
        .PC_OutE(PC_OutE),
        .PC_Plus4E(PC_Plus4E),
        .funct3E(funct3E)
    );

    // ============================================================
    // EU
    // ============================================================
    EU eu (
        .clk(clk),
        .reset_n(reset_n),
        .RD1E(RD1E),
        .RD2E(RD2E),
        .RDE(RDE),
        .ALUSrcE(ALUSrcE),
        .ALU_ControlE(ALU_ControlE),
        .PC_OutE(PC_OutE),
        .PC_Plus4E(PC_Plus4E),
        .ImmExtE(ImmExtE),

        .RegWriteE(RegWriteE),
        .MemWriteE(MemWriteE),
        .ResultSrcE(ResultSrcE),
        .BranchE(BranchE),
        .JumpLinkE(JumpE),
        .JumpLinkRegisterE(JumpRegE),
        .funct3(funct3E),

        .RDM(RDM),
        .ALUResultM(ALUResultM),
        .RegWriteM(RegWriteM),
        .MemWriteM(MemWriteM),
        .ResultSrcM(ResultSrcM),
        .WriteDataM(WriteDataM),
        .PC_Plus4M(PC_Plus4M),

        .PC_TargetE(PC_TargetE),
        .PCSrcE(PCSrcE),

        .VE(), .NE(), .CE()
    );

    // ============================================================
    // MU
    // ============================================================
    MU mu (
        .clk(clk),
        .reset_n(reset_n),

        .RegWriteM(RegWriteM),
        .MemWriteM(MemWriteM),
        .ResultSrcM(ResultSrcM),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM),
        .RDM(RDM),
        .PC_Plus4M(PC_Plus4M),

        .RegWriteW(RegWriteW),
        .ResultSrcW(ResultSrcW),
        .ALUResultW(ALUResultW),
        .ReadDataW(ReadDataW),
        .RDW(RDW),
        .PC_Plus4W(PC_Plus4W)
    );

    // ============================================================
    // WRITEBACK MUX
    // ============================================================
    WriteBack wb (
        .ResultSrcW(ResultSrcW),
        .ALUResultW(ALUResultW),
        .ReadDataW(ReadDataW),
        .PC_Plus4W(PC_Plus4W),
        .ResultW(ResultW)
    );

endmodule