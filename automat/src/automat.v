`timescale 1ns/1ps

module automat (
    input      clk,
    input      rst,
    input      x,
    output reg y
);
    reg [2:0] state;
    parameter [2:0] S0 = 3'd0,
                    S1 = 3'd1,
                    S2 = 3'd2,
                    S3 = 3'd3,
                    S4 = 3'd4,
                    S5 = 3'd5;

    always @(posedge clk) begin
        if (rst) begin
            state <= S0;
            y     <= 0;
        end else begin
            case (state)
                S0: if (x) state <= S4;
                    else   state <= S1;
                S1: if (x) state <= S3;
                    else   state <= S2;
                S2: begin state <= S0; y <= 1; end
                S3: begin state <= S0; y <= x; end
                S4: state <= S5;
                S5: begin state <= S0; y <= 0; end
                default: state <= S0;
            endcase
        end
    end
endmodule
