`include "ALU_Unit.v"
module EU(clk,reset_n,RD1E,RD2E,RDE,ALUSrcE,ALU_ControlE,PC_OutE,PC_Plus4E,ImmExtE,
          RegWriteE,MemWriteE,ResultSrcE,BranchE,JumpLinkE,JumpLinkRegisterE,funct3,
          RDM,ALUResultM,RegWriteM,MemWriteM,ResultSrcM,WriteDataM,PC_Plus4M,PC_TargetE,PCSrcE,VE,NE,CE
        );

        input wire [31:0]RD1E,RD2E,PC_OutE,PC_Plus4E,ImmExtE;
        input wire[4:0]RDE;
        input wire BranchE, JumpLinkE, JumpLinkRegisterE;
        input wire [2:0]ALU_ControlE,funct3;
        input wire [1:0]ALUSrcE,ResultSrcE;
        input wire clk,reset_n,RegWriteE,MemWriteE;
        output reg  [31:0]ALUResultM,WriteDataM,PC_Plus4M;
        output reg [4:0]RDM;
        output wire [31:0]PC_TargetE;
        output reg  RegWriteM,MemWriteM;
        output wire VE,CE,NE;
        output wire [1:0]PCSrcE;
        output reg [1:0] ResultSrcM;

    ALU_Unit Alu(.A(RD1E),
                 .B(SrcBE),.ALU_Control(ALU_ControlE),
                            .R(ALUResultE),.Z(ZE),.N(NE),.C(CE),.V(VE),.L(LE),.LU(LUE));
        wire ZE,LE,LUE;
        wire branch,jal,jalr;
        assign branch=BranchE;
        assign jal=JumpLinkE;
        assign jalr=JumpLinkRegisterE;
        wire BEQ_instr, BNE_instr, BLT_instr, BGE_instr, BLTU_instr, BGEU_instr;
        wire take_branch;
        wire [31:0]SrcBE;
        wire [31:0]ALUResultE;
        wire [31:0] WriteDataE;
        assign WriteDataE=RD2E;
        assign SrcBE = (ALUSrcE[0]) ? ImmExtE : RD2E;
        assign PC_TargetE = (jalr) ? ((RD1E + ImmExtE) & ~32'b1)
                           : (PC_OutE + ImmExtE);
        assign BEQ_instr  = branch & (funct3 == 3'b000);
        assign BNE_instr  = branch & (funct3 == 3'b001);
        assign BLT_instr  = branch & (funct3 == 3'b100);
        assign BGE_instr  = branch & (funct3 == 3'b101);
        assign BLTU_instr = branch & (funct3 == 3'b110);
        assign BGEU_instr = branch & (funct3 == 3'b111);
        assign take_branch =
            (BEQ_instr  &  ZE ) |
            (BNE_instr  & ~ZE ) |
            (BLT_instr  &  LE ) |
            (BGE_instr  & ~LE ) |
            (BLTU_instr &  LUE) |
            (BGEU_instr & ~LUE);
        assign PCSrcE[0] = take_branch | jalr;
        assign PCSrcE[1]=jal;
    always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
    begin
        RegWriteM<=0;
        MemWriteM<=0;
        ResultSrcM<=0;
        ALUResultM<=0;
        WriteDataM<=0;
        PC_Plus4M<= 0;
        RDM<=0;
    end
    else
    begin
        RegWriteM<=RegWriteE;
        MemWriteM<=MemWriteE;
        ResultSrcM<=ResultSrcE;
        ALUResultM<=ALUResultE;
        WriteDataM<=WriteDataE;
        PC_Plus4M<= PC_Plus4E;
        RDM<=RDE;
    end
end

endmodule