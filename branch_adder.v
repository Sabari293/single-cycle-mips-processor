module branch_adder(
    input [31:0] pc,
    input [31:0] offset,
    output [31:0] pcadd4,
    output [31:0] target
);
    assign pcadd4=pc+4;
    assign target=pcadd4+offset;
endmodule