// przerzutnik D z bramek

`timescale 1ns/10ps

// definicja przerzutnika D - opis strukturalny
module d_edge_ff_gates(d,clock,preset,clear,q,qn);
	output q, qn;
	input  d, clock, preset, clear;

nand  n1 (o1, preset, o4, o2),
        n2 (o2, clear, clock, o1),
	n3 (o3, clock, o2, o4),
	n4 (o4, d, o3, clear),
	n5 (q, preset, o2, qn),
	n6 (qn, q, o3, clear);

endmodule


// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, reset, set, zegar;
	wire wy, n_wy;
	
	d_edge_ff_gates przerz(we,zegar,set,reset,wy,n_wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_NAND.vcd");
	  	$dumpvars(0, we, reset, set, zegar, wy, n_wy);
		$monitor($time,": we=%b reset=%b set=%b =%b | Q=%b nQ=%d",
			we,reset,set,zegar,wy,n_wy);

	    zegar=1'b0; reset=1'b1; set=1'b1; we=1'b0;
	#15 we=1'b1;
	#20 reset=1'b0;
	#10 set=1'b0;
	#10 reset=1'b1;
	#20 we=1'b0;
	#10 set=1'b1;
	#10 set=1'b0;
	#10 set=1'b1;
	#20 we=1'b1;
	#10 we=1'b0;
	#20 reset=1'b0;
	#10 we=1'b1;
	#10 $finish;
	end
endmodule


