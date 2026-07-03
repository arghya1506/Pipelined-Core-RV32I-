module InstructionMem(A,RD_Mem);
input wire [31:0]A;
output wire[31:0]RD_Mem;
reg [31:0]mem [1023:0];
integer i;
initial 
begin
    for(i=0;i<1024;i=i+1)
         mem[i]=32'h00000013;
    mem[0] = 32'h00500093; // addi x1, x0, 5
    mem[1] = 32'h00500113; // addi x2, x0, 5
    mem[2] = 32'h00208863; // beq x1, x2, +16
    mem[3] = 32'h00000013; // nop
    mem[4] = 32'h00000013; // nop
    mem[5] = 32'h00100193; // addi x3, x0, 1 (wrong path)
    mem[6] = 32'h00200213; // addi x4, x0, 2 (target)
end
assign RD_Mem=mem[A[11:2]];
endmodule