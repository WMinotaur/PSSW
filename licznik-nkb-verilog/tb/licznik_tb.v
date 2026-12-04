`timescale 1ns/1ps
module licznik_tb;
    reg        clk;
    reg        rst;
    reg        x;
    wire [4:0] y;

    licznik dut (.clk(clk), .rst(rst), .x(x), .y(y));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1;
        x   = 0;
        #12  rst = 0;
        #350 x = 1;
        #30  x = 0;
        #60  $finish;
    end

    initial begin
        $dumpfile("licznik.vcd");
        $dumpvars(0, licznik_tb);
    end
endmodule
