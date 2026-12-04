// licznik - licznik synchroniczny N-bitowy

`timescale 1ns/10ps

// definicja licznika N-bitowego
module licznik (clk, OUT);
	parameter N=8;		// wartoœæ domyœlana 8 bitów
	input clk;
	output reg [N-1:0] OUT;

	initial OUT=0;

	always@(posedge clk)
		OUT=OUT+1;
endmodule

// urealnienie uk³adu i testowanie
module  licznik_test;
	
	reg zegar;
	wire [3:0] wy;
	
	licznik #(4) licz_4b(zegar,wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("licznik.vcd");
	  	$dumpvars(0, zegar,wy);
		$monitor($time,": Clk=%b | Q=%d",zegar,wy);

	    zegar=1'b0; 
	#400 $finish;
	end
endmodule


