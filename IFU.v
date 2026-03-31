`include "PC.v"
`include "InstructionMem.v"
module IFU(clk,reset_n,PCSrcE,PC_TargetE,InstrD,PC_OutD,PC_Plus4D);
input clk,reset_n;
input [1:0] PCSrcE;
input [31:0]PC_TargetE;
output reg [31:0]InstrD,PC_OutD,PC_Plus4D;
wire [31:0] pc_nextF,pc_outF,PC_Plus4F,InstrF;
PC ProgramCounter(.clk(clk),.reset_n(reset_n),.pc_next(pc_nextF),.pc_out(pc_outF));
InstructionMem IM(.A(pc_outF),.RD_Mem(InstrF));
assign PC_Plus4F = pc_outF + 32'd4;
assign pc_nextF =
        (PCSrcE == 2'b00) ? PC_Plus4F :
        (PCSrcE == 2'b01) ? PC_TargetE :
                           PC_TargetE;
always@(posedge clk or negedge reset_n)
begin
    if(!reset_n)
    begin
        InstrD<=32'h00000000;
        PC_OutD<=32'h00000000;
        PC_Plus4D<=32'h00000000;
    end
    else
    begin
        InstrD<=InstrF;
        PC_OutD<=pc_outF;
        PC_Plus4D<=PC_Plus4F;
    end
end
endmodule