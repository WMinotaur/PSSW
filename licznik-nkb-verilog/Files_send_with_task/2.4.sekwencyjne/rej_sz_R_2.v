// rej_sz_R - rejestr szeregowy (przesuwaj¹cy) z przerzutników D
// z asynchronicznym resetem i z parametrem N - liczba bitów

`timescale 1ns/10ps

// definicja rejestru N-bitowego
module rej_sz (i, r, clk, o);
	parameter N=8;		// wartoœæ domyœlana 8 bitów
	input i, r, clk;
	output reg o;
	reg  [N-1:0] q_reg;	// zmienna pomocnicza (rejestr) N-bitowa
//	wire [N-1:0] q_next;	// zmienna pomocnicza (przesuniêcie) N-bitowa

	always@(posedge clk, posedge r)
	if(r)				// kasowanie "1"
	begin
		q_reg = 0;
		o = q_reg[0];
// lub z przypisaniami nieblokuj¹cymi
//		q_reg <= 0;
//		o <= q_reg[0];
	end
	else
	begin
		q_reg = {i,q_reg[N-1:1]};	
		o = q_reg[0];
// lub z przypisaniami nieblokuj¹cymi
//		q_reg <= {i,q_reg[N-1:1]};	
//		o <= q_reg[0];
	end
//	assign q_next = {i,q_reg[N-1:1]};
//	assign o = q_reg[0];
endmodule

// urealnienie uk³adu i testowanie
module  rej_sz_test;
	
	reg we, reset, zegar;
	wire wy;
	
	rej_sz #(4) rej_4b(we,reset,zegar,wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("rej_sz_R_2.vcd");
	  	$dumpvars(0, we,reset,zegar,rej_4b.q_reg,wy);
		$monitor($time,": we=%d reset=%b Clk=%b Rej=%b| Q=%d",
			we,reset,zegar,rej_4b.q_reg,wy);

	    zegar=1'b0; reset=1'b0; we=1'b1;
	#05 reset=1'b1;
	#10 reset=1'b0;
	#20 we=1'b0;
	#50 we=1'b1;
	#20 we=1'b0;
	#30 we=1'b1;
	#90 $finish;
	end
endmodule


