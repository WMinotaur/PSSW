`timescale 1ns/1ps
module automat_tb;
    reg  clk;
    reg  rst;
    reg  x;
    wire y;

    automat dut (.clk(clk), .rst(rst), .x(x), .y(y));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("automat.vcd");
        $dumpvars(0, automat_tb);
        clk = 0;
        rst = 1;
        x   = 0;
        #10 rst = 0;
            x = 0; #10 x = 1; #10 x = 1;
        #10 x = 1; #10 x = 0; #10 x = 0;
        #10 x = 0; #10 x = 0; #10 x = 1;
        #10 x = 1; #10 x = 0; #10 x = 1;
        #10 x = 0; #10 x = 0; #10 x = 0;
        #10 x = 0; #10 x = 1; #10 x = 0;
        #10 x = 1; #10 x = 1; #10 x = 0;
        #10 x = 1; #10 x = 1; #10 x = 1;
        #10 x = 0; #10 x = 0; #10 x = 0;
        #10 x = 0; #10 x = 0; #10 x = 1;
        #10 x = 1; #10 x = 1; #10 x = 1;
        #20 $finish;
    end
endmodule
