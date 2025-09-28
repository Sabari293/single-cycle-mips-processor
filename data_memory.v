module data_memory(
    input clk, MemReadd,MemWrite,
    input wire [31:0] Addr,Data,
    output  reg [31:0] MemOut
);
    reg [31:0] datamem [0:65535];

    always @(posedge clk)begin
        if(MemReadd==1'b1)begin
            MemOut<=datamem[Addr];
        end
    end
    always @(posedge clk)begin
        if(MemOut==1'b0)begin
            MemOut<=Data;
        end
    end

endmodule