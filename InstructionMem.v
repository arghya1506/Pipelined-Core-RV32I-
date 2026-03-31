module InstructionMem(A,RD_Mem);
input wire [31:0]A;
output wire[31:0]RD_Mem;
reg [31:0]mem [1023:0];
integer i;
initial begin
    for(i=0;i<1024;i=i+1)
         mem[i]=32'h00000000;
   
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
    
    $display("mem[0]=%h",mem[0]);
    $display("mem[1]=%h",mem[1]);
    $display("mem[2]=%h",mem[2]);
    $display("mem[3]=%h",mem[3]);
    $display("mem[4]=%h",mem[4]);
    $display("mem[5]=%h",mem[5]);


end
assign RD_Mem=32'h00000013;
endmodule