// prz_d_SR - przerzutnik D z asynchronicznym setem i resetem
// zastosowano "proceduralne przypisania ci¹g³e"

`timescale 1ns/10ps

// definicja przerzutnika D
module prz_D (D, S, R, clock, Q, nQ);
	input D, S, R, clock;
	output Q, nQ;
	reg Q, nQ;
	
	always@(S, R)
	if(!R)
		begin
			assign  Q=0;
			assign nQ=1;
		end
	else
		if(!S)
			begin
				assign  Q=1;
				assign nQ=0;
			end
		else
			begin
				deassign Q;
				deassign nQ;
			end

	always @(posedge clock)
	begin
		 Q <= D;
		nQ <= !D;
	end

endmodule

// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, set, reset, zegar;
	wire wy, n_wy;
	
	prz_D przerz(we,set,reset,zegar,wy,n_wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_SR.vcd");
	  	$dumpvars(0, we, set, reset, zegar, wy, n_wy);
		$monitor($time,": we=%b set=%b reset=%b Clk=%b | Q=%b nQ=%d",
			we,set,reset,zegar,wy,n_wy);

	    zegar=1'b0; set=1'b1; reset=1'b1; we=1'b0;
	#05 set=1'b0;
	#20 reset=1'b0;
	#15 set=1'b1; reset=1'b1;
	#05 we=1'b1;
	#30 we=1'b0;
	#20 we=1'b1;
	#20 we=1'b0;
	#10 $finish;
	end
endmodule


