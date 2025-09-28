
module CPU_tb();
    reg clk;
    CPU cpu_inst();

    initial begin
        clk = 0;
        #200 $finish;
    end

    always #5 clk = ~clk; 
endmodule
