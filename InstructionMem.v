module InstructionMem(A,RD);
input wire [31:0]A;
output wire[31:0]RD;
reg [31:0]mem [1023:0];
assign RD=mem[A[11:2]];
initial begin
    mem[0]  = 32'h00500093; // addi x1, x0, 5
    mem[1]  = 32'h00a00113; // addi x2, x0, 10
    mem[2]  = 32'h00000013; // nop
    mem[3]  = 32'h00000013; // nop
    mem[4]  = 32'h00000013; // nop
    mem[5]  = 32'h002081b3; // add x3, x1, x2
    mem[6]  = 32'h00000013; // nop
    mem[7]  = 32'h00000013; // nop
    mem[8]  = 32'h00000013; // nop
    mem[9]  = 32'h40110233; // sub x4, x2, x1
end
endmodule