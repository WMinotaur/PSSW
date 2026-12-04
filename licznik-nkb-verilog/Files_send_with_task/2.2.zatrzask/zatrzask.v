// zatrzask

`timescale 1ns/10ps

// definicja zatrzasku
module latch(input E, I, output reg Q);

	always @(*)
	if(E) Q = I;

endmodule

// urealnienie uk³adu i testowanie
module  latch_test;
	
	reg we, en;
	wire wy, n_wy;
	
	latch zatrz_1(en, we, wy);

// definicja sygna³ów wymuszaj¹cych

always
	#20 en=~en;

initial
	begin
		$dumpfile("zatrzask.vcd");
	  	$dumpvars(0,we,en,wy);
		$monitor($time,": I=%b E=%b | Q=%b",we,en,wy);

	    en=1'b0;
	    we=1'b0;
	#15 we=1'b1;
	#20 we=1'b0;
	#20 we=1'b1;
	#10 we=1'b0;
	#20 $finish;
	end
endmodule


