module PC(
    input clk,reset,
    input [31:0] nxtpc,output reg [31:0] pc
);
    always @(posedge clk or posedge reset) begin
        if(reset)begin
            pc<=32'b0;
        end
        else begin
            pc<=nxtpc;
        end

    end
endmodule