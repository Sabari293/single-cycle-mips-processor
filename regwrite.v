module Register(
    input clk,
    input regwr,
    input [31:0] write_regdata,
    input [4:0] rs,rt,rd,
    output [31:0] r1val,r2val
);   
    reg [31:0] regdata [0:31];
    assign r1val=regdata[rs];
    assign r2val=regdata[rt];
    always @(posedge clk) begin
        if (regwr && rd != 0) begin
            regdata[rd] <= write_regdata;  
        end
    end
endmodule