module ALU(
    input [3:0]ALU,
    input [31:0]A,B,
    output reg [31:0] out,
    output zero
);
    always @(*)begin
        case (ALU)
            4'b0000: out<=A+B;
            4'b0001: out<=A-B;
            4'b0010: out<=A & B;
            4'b0011:out<=A | B;
        endcase    
        
    end
    assign zero=(out==0)?1'b1:1'b0 ;

endmodule