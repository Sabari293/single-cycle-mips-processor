module CPU();
    reg clk = 0;

    wire [31:0] PC, PC4, branchTgt;
    wire [31:0] instruction;
    wire [31:0] ALUOut, MemOut;
    wire [31:0] Reg1Val, Reg2Val;
    wire [31:0] ALUInput2, WrRegData;
    wire [4:0] Rs, Rt, WrReg;
    wire [3:0] ALUOp;
    wire MemRd, MemWr, RegWr, zero;
    wire [31:0] offset;
    wire [31:0] Addreg, data;

    PC pc_inst(clk, 1'b0, PC4, PC);
    Instr_M im_inst(PC, instruction);
    cpu_control cp_inst(
        clk, zero, instruction, PC, branchTgt, MemOut, ALUOut, Reg2Val,
        MemRd, MemWr, RegWr, ALUOp, ALUInput2, PC4, offset, WrRegData, Rs, Rt, WrReg, Addreg, data
    );
    data_memory dm_inst(clk, MemRd, MemWr, ALUOut, Reg2Val, MemOut);
    Register rf_inst(clk, RegWr, WrRegData, Rs, Rt, WrReg, Reg1Val, Reg2Val);
    ALU alu_inst(ALUOp, Reg1Val, ALUInput2, ALUOut, zero);
    branch_adder ba_inst(PC, offset, PC4, branchTgt);

    always #5 clk = ~clk;
endmodule
