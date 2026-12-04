`timescale 1ns/1ps

module licznik (
    input            clk,
    input            rst,
    input            x,
    output reg [4:0] y
);
    always @(posedge clk) begin
        if (rst)
            y <= 5'd0;
        else if (x)
            y <= 5'd31;
        else if (y >= 5'd30)
            y <= 5'd0;
        else
            y <= y + 5'd1;
    end
endmodule
