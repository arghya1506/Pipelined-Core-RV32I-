`include "PipelinedTop.v"
module CpuTopTb();
reg clk,rst;
PipelinedTop PT(.clk(clk),.reset(rst));
initial 
begin
    $dumpfile("SingleCycle.vcd");
    $dumpvars(0);
end
initial 
begin
    clk=0;


    rst=1'b0;
    #20;
    rst=1'b1;
    #1500;
    $finish;
end
always
begin
    #20 clk=~clk;
    
end

endmodule


