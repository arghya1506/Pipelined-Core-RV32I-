`include "Control_Unit.v"
`include "RegFile32.v"
`include "ImmGen.v"
module DU(input wire [31:0]InstrD,PC_OutD,PC_Plus4D,ResultW,
          input wire[4:0]RDW,
          input wire RegWriteW,clk,reset_n,
          output reg RegWriteE,MemWriteE,
          output reg[1:0]ResultSrcE,ALUSrcE,
          output reg BranchE,JumpLinkE,JumpLinkRegisterE,
          output reg[2:0]ALU_ControlE,funct3E,
          output reg[4:0]RDE,
          output reg [31:0]PC_Plus4E,PC_OutE,ImmExtE,RD1E,RD2E);
          wire [1:0]ImmSrcD,ResultSrcD,ALUSrcD;
          wire RegWriteD,MemWriteD,BranchD,JumpLinkRegisterD,JumpLinkD;
 
          wire [2:0] ALU_ControlD;
          wire [31:0]ImmExtD,RD1D,RD2D;
          wire [4:0]RDD;
          Control_Unit CU(.Op(InstrD[6:0]),.funct3(InstrD[14:12]),.funct7(InstrD[31:25]),.ResultSrc(ResultSrcD),
                          .ALUSrc(ALUSrcD),.ImmSrc(ImmSrcD),.MemWrite(MemWriteD),.RegWrite(RegWriteD),
                          .ALU_Control(ALU_ControlD),.branch(BranchD),.jal(JumpLinkD),
                          .jalr(JumpLinkRegisterD));
          RegFile32 Register(.clk(clk),.A1(InstrD[19:15]),.A2(InstrD[24:20]),.A3(RDW),
                             .WE3(RegWriteW),.WD3(ResultW),.RD1(RD1D),.RD2(RD2D));
          ImmGen ImmediateGenerator(.instr(InstrD),.ImmSrc(ImmSrcD),.ImmExt(ImmExtD));
assign RDD=InstrD[11:7];
always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
    begin
        RegWriteE <= 0;
        MemWriteE <= 0;
        ResultSrcE <= 0;
        ALUSrcE <= 0;
        BranchE <= 0;
        JumpLinkE <= 0;
        JumpLinkRegisterE <= 0;
        ALU_ControlE <= 0;
        RD1E <= 0;
        RD2E <= 0;
        PC_OutE <= 0;
        PC_Plus4E <= 0;
        RDE <= 0;
        ImmExtE <= 0;
        funct3E<=0;
    end
    else
    begin
        RegWriteE<=RegWriteD;
        MemWriteE<=MemWriteD;
        ResultSrcE<=ResultSrcD;
        ALU_ControlE<=ALU_ControlD;
        ALUSrcE<=ALUSrcD;
        BranchE<=BranchD;
        JumpLinkRegisterE<=JumpLinkRegisterD;
        JumpLinkE<=JumpLinkD;
        RD1E<=RD1D;
        RD2E<=RD2D;
        PC_OutE<=PC_OutD;
        PC_Plus4E<= PC_Plus4D;
        RDE<=RDD;
        ImmExtE<=ImmExtD;
        funct3E<=InstrD[14:12];
    end
end

endmodule