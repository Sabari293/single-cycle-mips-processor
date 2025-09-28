module Instr_M(
    input [31:0] pc,
    output [31:0] out
);
    reg [31:0] instr [0:65535];
    
    assign out=instr[pc];
    
endmodule