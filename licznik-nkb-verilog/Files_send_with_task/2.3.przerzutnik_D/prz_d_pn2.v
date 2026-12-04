// prz_d_pn2 - przerzutnik D (opis z przypisaniami nieblokuj¹cymi)

`timescale 1ns/10ps

// definicja przerzutnika D
module prz_D (D, clock, Q, nQ);
	input  D, clock;
	output Q, nQ;
	
	reg Q, nQ;
	
	always @(posedge clock)
	begin
		 Q <= #1 D;
		nQ <= #1 ~Q;
	end

endmodule

// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, zegar;
	wire wy, n_wy;
	
	prz_D przerz(we,zegar,wy,n_wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_pn2.vcd");
	  	$dumpvars; //(0,we, zegar, wy, n_wy);
		$monitor($time,": we=%b Clk=%b | Q=%b nQ=%d",we,zegar,wy,n_wy);

	    zegar=1'b0;
	    we=1'b0;
	#15 we=1'b1;
	#20 we=1'b0;
	#25 we=1'b1;
	#10 we=1'b0;
	#20 $finish;
	end
endmodule


