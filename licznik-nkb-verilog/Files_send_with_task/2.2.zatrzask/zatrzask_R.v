// zatrzask z wej. zeruj¹cym (reset)

`timescale 1ns/10ps

// definicja zatrzasku
module latch(input E, I, R, output reg Q);

	always @(*)
	if(~R)			// wy¿szy priorytet reset
	   Q=0;
	else
	   if(E)
	      Q=I;

endmodule

// urealnienie uk³adu i testowanie
module  latch_test;
	
	reg we, en, reset;
	wire wy;
	
	latch zatrz_R(en, we, reset, wy);

// definicja sygna³ów wymuszaj¹cych

always
	#20 en=~en;

initial
	begin
		$dumpfile("zatrz_R.vcd");
	  	$dumpvars(0,we,en,reset,wy);
		$monitor($time,": I=%b E=%b reset=%b | Q=%b",we,en,reset,wy);

	    en=1'b0; we=1'b0; reset=1'b1;
	#15 we=1'b1;
	#10 reset=1'b0;
	#20 we=1'b0;
	#10 we=1'b1;
	#10 reset=1'b1;
	#5  we=1'b0;
	#5  we=1'b1;
	#10 reset=1'b0;
	#10 $finish;
	end
endmodule

