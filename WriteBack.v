module WriteBack(
    input wire [1:0] ResultSrcW,
    input wire [31:0] ALUResultW,
    input wire [31:0] ReadDataW,
    input wire [31:0] PC_Plus4W,
    output reg [31:0] ResultW
);

always @(*) begin
    case (ResultSrcW)
        2'b00: ResultW = ReadDataW;   
        2'b01: ResultW = ALUResultW;    
        2'b10: ResultW = PC_Plus4W;     
        default: ResultW = 32'b0;
    endcase
end

endmodule