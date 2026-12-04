// prz_d_RsS_2 - przerzutnik D z asynchronicznym resetem i
//		synchronicznym setem wersja z instr "casex"

`timescale 1ns/10ps

// definicja przerzutnika D
module prz_D (D, R, S, clock, Q, nQ);
	input D, R, S, clock;
	output Q, nQ;
	reg Q, nQ;
	
	always @(posedge clock, negedge R)
	casex ({R,S})
		2'b0x: begin Q <= 0; nQ <= 1; end
		2'b10: begin Q <= 1; nQ <= 0; end
		2'b11: begin Q <= D; nQ <= ~D; end
	endcase
endmodule

// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, reset, set, zegar;
	wire wy, n_wy;
	
	prz_D przerz(we,reset,set,zegar,wy,n_wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_RsS_2.vcd");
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


