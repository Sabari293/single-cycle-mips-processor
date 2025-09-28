module cpu_control(
    input clk,
    input zero,
    input [31:0] instr, PC, branchtarget, mout, alu, regval,
    output reg memread, memwrite, regwire,
    output reg [3:0] ALUop,
    output reg [31:0] ALUinput, newpc, offset, wireregdata,
    output reg [4:0] Rs, Rt, wirereg,   // << make reg
    output reg [31:0] Addreg, data
);

    wire [4:0] Rd = instr[15:11];
    wire [5:0] opcode = instr[31:26];
    wire [5:0] fun = instr[5:0];
    wire [15:0] immed = instr[15:0];
    wire [31:0] ext_time = {{16{immed[15]}}, immed};

    

    always @(posedge clk) begin
        Rs <= instr[25:21];
        Rt <= instr[20:16];
        case (opcode)
            6'b000000: begin
                case(fun)
                    6'b100000: ALUop <= 4'b0010;
                    6'b100010: ALUop <= 4'b0001;
                    6'b100100: ALUop <= 4'b0010;
                    6'b100101: ALUop <= 4'b0011;
                    default:   ALUop <= 4'b0000;
                endcase
                ALUinput <= regval;
                wireregdata <= alu;
                wirereg <= Rd;
                regwire <= 1'b1;
                memread <= 1'b0;
                memwrite <= 1'b0;
                newpc <= PC + 4;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            6'b001000: begin
                ALUop <= 4'b0010;
                ALUinput <= ext_time;
                wirereg <= Rt;
                regwire <= 1'b1;
                memread <= 1'b0;
                memwrite <= 1'b0;
                newpc <= PC + 4;
                wireregdata <= alu;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            6'b100011: begin
                ALUop <= 4'b0010;
                ALUinput <= ext_time;
                wirereg <= Rt;
                regwire <= 1'b1;
                memread <= 1'b1;
                memwrite <= 1'b0;
                newpc <= PC + 4;
                wireregdata <= mout;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            6'b101011: begin
                ALUop <= 4'b0010;
                ALUinput <= ext_time;
                wirereg <= 5'b0;
                regwire <= 1'b0;
                memread <= 1'b0;
                memwrite <= 1'b1;
                newpc <= PC + 4;
                wireregdata <= 32'b0;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            6'b000100: begin
                ALUop <= 4'b0001;
                ALUinput <= regval;
                wirereg <= 5'b0;
                regwire <= 1'b0;
                memread <= 1'b0;
                memwrite <= 1'b0;
                if (zero)
                    newpc <= branchtarget;
                else
                    newpc <= PC + 4;
                wireregdata <= 32'b0;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            6'b000101: begin
                ALUop <= 4'b0001;
                ALUinput <= regval;
                wirereg <= 5'b0;
                regwire <= 1'b0;
                memread <= 1'b0;
                memwrite <= 1'b0;
                if (!zero)
                    newpc <= branchtarget;
                else
                    newpc <= PC + 4;
                wireregdata <= 32'b0;
                Addreg <= PC;
                data <= regval;
                offset <= ext_time;
            end
            default: begin
                ALUop <= 4'b0000;
                ALUinput <= 32'b0;
                wireregdata <= 32'b0;
                wirereg <= 5'b0;
                regwire <= 1'b0;
                memread <= 1'b0;
                memwrite <= 1'b0;
                newpc <= PC + 4;
                Addreg <= PC;
                data <= 32'b0;
                offset <= 32'b0;
            end
        endcase
    end
endmodule
