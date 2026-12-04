// zatrzask z wej. zeruj¹cym (reset) i ustawiaj¹cym (set) - aktywne "0"
// wersja 2 z instrukcj¹ "casex"

`timescale 1ns/10ps

// definicja zatrzasku
module latch(input E, I, R, S, output reg Q);

	always @(*)
		casex({R,S,E})
			3'b0xx:Q=1'b0;
			3'b10x:Q=1'b1;
			3'b111:Q=I;
		endcase

endmodule

// urealnienie uk³adu i testowanie
module  latch_test;
	
	reg we, en, reset, set;
	wire wy;
	
	latch zatrz_R(en, we, reset, set, wy);

// definicja sygna³ów wymuszaj¹cych

always
	#20 en=~en;

initial
	begin
		$dumpfile("zatrz_RS_2.vcd");
	  	$dumpvars(0,we,en,reset,set,wy);
		$monitor($time,": I=%b E=%b reset=%b set=%b | Q=%b",
			we,en,reset,set,wy);

	    en=1'b0; we=1'b0; reset=1'b1; set=1'b1;
	#15 we=1'b1;
	#10 reset=1'b0;
	# 5 set=1'b0;
	#15 reset=1'b1;
	#15 we=1'b0;
	#10 set=1'b1;
	#10 we=1'b1;
	#10 set=1'b0;
	#10 reset=1'b0;
	#10 we=1'b0;
	#10 reset=1'b1;
	#10 set=1'b1;
	#10 $finish;
	end
endmodule


