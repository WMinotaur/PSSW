// prz_d_RsS - przerzutnik D z asynchronicznym resetem i
//		synchronicznym setem (wersja z zagnie¿d¿onym if-else)

`timescale 1ns/10ps

// definicja przerzutnika D
module prz_D (D, R, S, clock, Q, nQ);
	input D, R, S, clock;
	output Q, nQ;
	reg Q, nQ;
	
	always @(posedge clock, negedge R)
	if(~R)
		begin
			 Q <= 0; nQ <= 1;
		end
	else if(~S)
		begin
			 Q <= 1; nQ <= 0;
		end
	else
		begin
			 Q <= D; nQ <= ~D;
		end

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
		$dumpfile("prz_d_RsS.vcd");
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


