// prz_d_R - przerzutnik D z asynchronicznym resetem

`timescale 1ns/10ps

// definicja przerzutnika D
module prz_D (D, R, clock, Q, nQ);
	input D, R, clock;
	output Q, nQ;
	reg Q, nQ;
	
	always @(posedge clock, negedge R)
	if(~R)
		begin
			 Q <= 0;
			nQ <= 1;
		end
	else
		begin
			 Q <= D;
			nQ <= ~D;
		end

endmodule

// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, reset, zegar;
	wire wy, n_wy;
	
	prz_D przerz(we,reset,zegar,wy,n_wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_R.vcd");
	  	$dumpvars(0, we, reset, zegar, wy, n_wy);
		$monitor($time,": we=%b reset=%b Clk=%b | Q=%b nQ=%d",
			we,reset,zegar,wy,n_wy);

	    zegar=1'b0; reset=1'b1; we=1'b0;
	#15 we=1'b1;
	#20 reset=1'b0;
	#20 we=1'b0;
	#10 reset=1'b1;
	#25 we=1'b1;
	#10 we=1'b0;
	#20 reset=1'b0;
	#10 we=1'b1;
	#10 $finish;
	end
endmodule


