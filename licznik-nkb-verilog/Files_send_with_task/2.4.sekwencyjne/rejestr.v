// rejestr_R - rejestr z przerzutników D z asynchronicznym resetem
// z parametrem N - liczba bitów

`timescale 1ns/10ps

// definicja rejestru N-bitowego
module rejestr (d, r, clk, q);
	parameter N=8;		// wartoœæ domyœlana 8 bitów
	input [N-1:0] d;	// zmienna d jest N-bitowa
	input r,clk;
	output reg [N-1:0] q;		// zmienna wyj. te¿ jest N-bitowa

	always@(posedge clk, posedge r)
	if(r)
		q <= 1'b0;
	else
		q <= d;
endmodule

// urealnienie uk³adu i testowanie
module  rejestr_test;
	
	reg [3:0] we;
	reg reset, zegar;
	wire [3:0] wy;
	
	rejestr #(4) rej_4b(we,reset,zegar,wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("rejestr.vcd");
	  	$dumpvars(0, we, reset, zegar, wy);
		$monitor($time,": we=%d reset=%b Clk=%b | Q=%d",
			we,reset,zegar,wy);

	    zegar=1'b0; reset=1'b0; we=4'd9;
	#05 reset=1'b1;
	#10 reset=1'b0;
	#15 we=4'd7;
	#30 we=4'd11;
	#20 we=4'd2;
	#20 we=4'd10;
	#15 $finish;
	end
endmodule


