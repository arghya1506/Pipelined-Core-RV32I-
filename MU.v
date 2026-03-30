`include "DataMem.v"
module MU(clk,reset_n,RegWriteM,MemWriteM,ResultSrcM,ALUResultM,WriteDataM,RDM,PC_Plus4M,
          RegWriteW,ResultSrcW,ALUResultW,ReadDataW,RDW,PC_Plus4W);
          input wire clk,reset_n,RegWriteM,MemWriteM;
          input wire [1:0]ResultSrcM;
          input wire[31:0]WriteDataM,PC_Plus4M,ALUResultM;
          output reg RegWriteW;
          output reg [1:0]ResultSrcW;
          output reg [31:0]ALUResultW,ReadDataW,PC_Plus4W;
          wire [31:0]ReadDataM;
          input wire [4:0] RDM;
          output reg [4:0] RDW;
          DataMem DM(.clk(clk),.WE(MemWriteM),.A(ALUResultM),.WD(WriteDataM),.RD(ReadDataM));
always @(posedge clk or negedge reset_n)
begin
    if (!reset_n)
    begin
        RegWriteW<=0;
        ResultSrcW<=0;
        ALUResultW<=0;
        ReadDataW<=0;
        PC_Plus4W<=0;
        RDW<=0;
    end
    else
    begin
        RegWriteW<=RegWriteM;
        ResultSrcW<=ResultSrcM;
        ALUResultW<=ALUResultM;
        ReadDataW<=ReadDataM;
        PC_Plus4W<= PC_Plus4M;
        RDW<=RDM;
    end
end


endmodule